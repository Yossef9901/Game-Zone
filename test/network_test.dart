import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_zone/providers/games_provider.dart';
import 'package:game_zone/services/api_service.dart';

import 'support/fake_deals.dart';

void main() {
  test(
    'Dio GET uses Steam query and converts and deduplicates deals',
    () async {
      final api = fakeDeals((request) async {
        expect(request.method, 'GET');
        expect(request.uri.host, 'www.cheapshark.com');
        expect(request.queryParameters, {
          'storeID': 1,
          'pageNumber': 0,
          'pageSize': 30,
        });
        expect(request.headers['User-Agent'], contains('GameZone'));
        return [
          deal,
          deal,
          {'title': 'Incomplete record'},
        ];
      });
      final games = await api.fetchGames();
      expect(games.single.salePrice, 5.50);
    },
  );

  for (final scenario in [
    (DioExceptionType.connectionError, null, 'internet connection'),
    (DioExceptionType.connectionTimeout, null, 'Connecting'),
    (DioExceptionType.receiveTimeout, null, 'respond'),
    (DioExceptionType.badResponse, 503, 'temporarily'),
    (DioExceptionType.badResponse, 429, 'Too many requests'),
  ]) {
    test('maps ${scenario.$1.name} ${scenario.$2 ?? ""}', () async {
      final api = fakeDeals((request) async {
        throw DioException(
          requestOptions: request,
          type: scenario.$1,
          response: Response(requestOptions: request, statusCode: scenario.$2),
        );
      });
      await expectLater(
        api.fetchGames(),
        throwsA(
          isA<ApiException>().having(
            (error) => error.message,
            'message',
            contains(scenario.$3),
          ),
        ),
      );
    });
  }

  test('distinguishes malformed and empty responses', () async {
    await expectLater(
      fakeDeals((_) async => {'invalid': true}).fetchGames(),
      throwsA(
        isA<ApiException>().having(
          (error) => error.message,
          'message',
          contains('unexpected'),
        ),
      ),
    );
    expect(await fakeDeals((_) async => []).fetchGames(), isEmpty);
  });

  test(
    'shares one refresh, preserves prior data, and retries with filters intact',
    () async {
      final pending = Completer<Object?>();
      var requested = 0;
      final games = GamesProvider(
        fakeDeals((request) async {
          requested++;
          if (requested == 1) return pending.future;
          if (requested == 2) {
            throw DioException(
              requestOptions: request,
              type: DioExceptionType.connectionError,
            );
          }
          return [deal];
        }),
      );
      addTearDown(games.dispose);
      games.search('trail');
      games.changeSort(GameSort.lowestPrice);

      final first = games.refresh();
      expect(identical(first, games.refresh()), isTrue);
      await Future<void>.delayed(Duration.zero);
      expect(games.isLoading, isTrue);
      pending.complete([deal]);
      await first;
      expect(requested, 1);
      await games.refresh();
      expect(games.error, contains('internet'));
      expect(games.visibleGames.single.title, 'Star Trail');
      await games.refresh();
      expect(games.error, isNull);
      expect(games.sort, GameSort.lowestPrice);
      expect(games.query, 'trail');
      expect(requested, 3);
    },
  );
}

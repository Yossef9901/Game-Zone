import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_zone/main.dart';
import 'package:game_zone/providers/games_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_deals.dart';

Future<void> _boot(WidgetTester tester, GameZoneApp app) async {
  await tester.pumpWidget(app);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 700));
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'guard blocks direct routes, validates login and creates an explicit guest session',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await _boot(
        tester,
        GameZoneApp(
          initialLocation: '/cart',
          api: fakeDeals((_) async => [deal]),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Your cart'), findsNothing);
      final router = GoRouter.of(tester.element(find.byType(Scaffold)));
      for (final path in ['/profile', '/favorites', '/home/game/7']) {
        router.go(path);
        await tester.pumpAndSettle();
        expect(find.text('Sign in'), findsOneWidget);
      }
      expect(find.byType(Image), findsOneWidget);
      await _tap(tester, find.text('Sign in'));
      expect(find.text('Enter your email address.'), findsOneWidget);
      expect(find.text('Enter your password.'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).first, 'invalid');
      await tester.enterText(find.byType(TextFormField).last, '123');
      await _tap(tester, find.byTooltip('Show password'));
      expect(find.byTooltip('Hide password'), findsOneWidget);
      await _tap(tester, find.text('Sign in'));
      expect(find.text('Enter a valid email address.'), findsOneWidget);
      expect(find.text('Use at least 6 characters.'), findsOneWidget);
      await _tap(tester, find.text('Continue as guest'));
      expect(find.text('Star Trail'), findsOneWidget);
      router.go('/home/game/7');
      await tester.pumpAndSettle();
      expect(find.textContaining('Open a deal'), findsOneWidget);
      router.go('/unknown-page');
      await tester.pumpAndSettle();
      expect(find.text('This page could not be found.'), findsOneWidget);
    },
  );

  testWidgets('guest can search, open a deal, and confirm or cancel checkout', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({'demoEmail': ''});
    var requests = 0;
    await _boot(
      tester,
      GameZoneApp(
        api: fakeDeals((_) async {
          requests++;
          return [deal];
        }),
      ),
    );
    await tester.pumpAndSettle();

    final search = find.byType(TextField);
    await tester.enterText(search, 'unmatched');
    await tester.pumpAndSettle();
    expect(find.text('No games match your search.'), findsOneWidget);

    await tester.enterText(search, 'star');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Star Trail'));
    expect(find.text('Game details'), findsOneWidget);
    await _tap(tester, find.byTooltip('Add to favorites'));
    await _tap(tester, find.text('Add to cart'));
    expect(find.text('In cart'), findsOneWidget);

    await _tap(tester, find.byTooltip('Back'));
    expect(find.byTooltip('Cart (1)'), findsOneWidget);
    await _tap(tester, find.text('Favorites'));
    await _tap(tester, find.text('Star Trail'));
    expect(find.text('Game details'), findsOneWidget);
    expect(find.byTooltip('Remove from favorites'), findsOneWidget);
    await _tap(tester, find.byTooltip('Back'));

    await _tap(tester, find.byTooltip('Cart (1)'));
    expect(find.textContaining('Total'), findsOneWidget);
    await _tap(tester, find.text('Checkout'));
    await _tap(tester, find.text('Cancel'));
    expect(find.text('Star Trail'), findsOneWidget);

    await _tap(tester, find.text('Checkout'));
    await _tap(tester, find.text('Confirm'));
    expect(find.text('Order Confirmed'), findsOneWidget);
    await _tap(tester, find.text('Done'));
    expect(find.text('Your cart is empty.'), findsOneWidget);
    expect(requests, 1);

    await _tap(tester, find.text('Profile'));
    await _tap(tester, find.text('Dark mode'));
    expect(
      Theme.of(tester.element(find.text('Dark mode'))).brightness,
      Brightness.light,
    );
    await _tap(tester, find.text('Log out'));
    expect(find.text('Sign in'), findsOneWidget);
    expect(
      Theme.of(tester.element(find.text('Sign in'))).brightness,
      Brightness.light,
    );
  });

  testWidgets(
    'shows loading, offline error, retry, empty catalog, and refresh on empty',
    (tester) async {
      SharedPreferences.setMockInitialValues({'demoEmail': ''});
      final initial = Completer<Object?>();
      RequestOptions? firstRequest;
      var requests = 0;
      await _boot(
        tester,
        GameZoneApp(
          api: fakeDeals((request) async {
            requests++;
            if (requests == 1) {
              firstRequest = request;
              return initial.future;
            }
            return requests == 2 ? [] : [deal];
          }),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      initial.completeError(
        DioException(
          requestOptions: firstRequest!,
          type: DioExceptionType.connectionError,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('internet connection'), findsOneWidget);
      await _tap(tester, find.text('Retry'));
      expect(find.text('No deals available.'), findsOneWidget);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, 420));
      await tester.pumpAndSettle();
      expect(find.text('Star Trail'), findsOneWidget);
      await tester.drag(
        find.byType(CustomScrollView).first,
        const Offset(0, 420),
      );
      await tester.pumpAndSettle();
      expect(requests, 4);
    },
  );

  testWidgets(
    'long titles and prices fit small, wide and large-text layouts in both themes',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final longDeal = {
        ...deal,
        'title': 'A very long name for a game with more details than can fit in the catalog',
        'salePrice': '12345.60',
        'normalPrice': '123456.90',
      };
      for (final dark in [true, false]) {
        await tester.pumpWidget(const SizedBox.shrink());
        SharedPreferences.setMockInitialValues({
          'demoEmail': '',
          'prefersDark': dark,
        });
        tester.view.physicalSize = const Size(320, 580);
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        await _boot(
          tester,
          GameZoneApp(api: fakeDeals((_) async => [longDeal])),
        );
        await tester.pumpAndSettle();
        final grid = find.byType(GridView, skipOffstage: false);
        final catalog = find.byType(CustomScrollView).first;
        final games = tester.element(catalog).read<GamesProvider>();
        expect(
          games.visibleGames,
          hasLength(1),
          reason: 'loading=${games.isLoading}; error=${games.error}',
        );
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final scroll = tester.state<ScrollableState>(
          find.descendant(of: catalog, matching: find.byType(Scrollable)).first,
        );
        if (grid.evaluate().isEmpty) {
          scroll.position.jumpTo(scroll.position.maxScrollExtent);
          await tester.pumpAndSettle();
        }
        expect(grid, findsOneWidget);
        expect(
          (tester.widget<GridView>(grid).gridDelegate
                  as SliverGridDelegateWithFixedCrossAxisCount)
              .crossAxisCount,
          1,
        );
        expect(tester.takeException(), isNull);

        tester.view.physicalSize = const Size(820, 380);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        tester.view.physicalSize = const Size(460, 850);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    },
  );
}

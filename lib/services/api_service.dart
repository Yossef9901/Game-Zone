import 'package:dio/dio.dart';

import '../models/game_model.dart';

class ApiService {
  ApiService({Dio? client})
    : _client =
          client ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 8),
              receiveTimeout: const Duration(seconds: 12),
            ),
          );

  final Dio _client;

  Future<List<Game>> fetchGames() async {
    try {
      final response = await _client.get<Object?>(
        'https://www.cheapshark.com/api/1.0/deals',
        queryParameters: {'storeID': 1, 'pageNumber': 0, 'pageSize': 30},
        options: Options(
          headers: {
            'User-Agent': 'GameZone/1.1 (Flutter university project)',
            'Accept': 'application/json',
          },
        ),
      );
      final records = response.data;
      if (records is! List) {
        throw const FormatException('Expected a list');
      }

      final gamesById = <String, Game>{};
      for (final record in records) {
        if (record is! Map<String, dynamic>) continue;
        try {
          final game = Game.fromJson(record);
          if (!gamesById.containsKey(game.id)) {
            gamesById[game.id] = game;
          }
        } on FormatException {
          // Keep valid deals if one record is incomplete.
          continue;
        }
      }
      if (records.isNotEmpty && gamesById.isEmpty) {
        throw const FormatException('No valid game deals');
      }
      return gamesById.values.toList();
    } on DioException catch (error) {
      throw ApiException(_messageFor(error));
    } on FormatException {
      throw const ApiException(_invalidResponse);
    }
  }

  static const _invalidResponse =
      'The store sent an unexpected response. Try again.';

  String _messageFor(DioException error) {
    if (error.error is FormatException) return _invalidResponse;
    if (error.response?.statusCode == 429) {
      return 'Too many requests. Wait a moment and try again.';
    }
    return switch (error.type) {
      DioExceptionType.connectionError =>
        'Could not reach the store. Check your internet connection.',
      DioExceptionType.connectionTimeout =>
        'Connecting to the store took too long. Try again.',
      DioExceptionType.receiveTimeout =>
        'The store took too long to respond. Try again.',
      DioExceptionType.badResponse =>
        'The store is temporarily unable to load deals. Try again.',
      _ => 'Could not load deals. Try again.',
    };
  }
}

class ApiException implements Exception {
  const ApiException(this.message);
  final String message;
}

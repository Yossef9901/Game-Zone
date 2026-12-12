import 'package:flutter/foundation.dart';

import '../models/game_model.dart';
import '../services/api_service.dart';

enum GameSort { featured, lowestPrice, biggestDiscount }

class GamesProvider extends ChangeNotifier {
  GamesProvider(this._api);

  final ApiService _api;
  List<Game> _games = [];
  bool isLoading = false;
  String? error;
  String _query = '';
  GameSort sort = GameSort.featured;
  Future<void>? _request;
  bool _started = false;
  String get query => _query;
  bool get hasStarted => _started;

  List<Game> get visibleGames {
    final games = _games
        .where((game) => game.title.toLowerCase().contains(_query))
        .toList();
    switch (sort) {
      case GameSort.featured:
        break;
      case GameSort.lowestPrice:
        games.sort((a, b) => a.salePrice.compareTo(b.salePrice));
      case GameSort.biggestDiscount:
        games.sort((a, b) => b.discount.compareTo(a.discount));
    }
    return games;
  }

  bool get hasGames => _games.isNotEmpty;

  void search(String value) {
    _query = value.trim().toLowerCase();
    notifyListeners();
  }

  void changeSort(GameSort value) {
    sort = value;
    notifyListeners();
  }

  Future<void> loadOnce() => _started ? Future<void>.value() : refresh();

  Future<void> refresh() =>
      _request ??= Future<void>.microtask(_load)
          .whenComplete(() => _request = null);

  Future<void> _load() async {
    _started = true;
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      _games = await _api.fetchGames();
    } on ApiException catch (exception) {
      error = exception.message;
    } catch (_) {
      error = 'Could not load the games. Try again.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

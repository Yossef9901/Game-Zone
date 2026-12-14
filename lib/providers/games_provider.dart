import 'package:flutter/foundation.dart';

import '../models/game_model.dart';
import '../services/api_service.dart';

enum GameSort {
  featured('Featured'),
  lowestPrice('Lowest price'),
  biggestDiscount('Biggest discount');

  const GameSort(this.label);

  final String label;
}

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
    final matches = <Game>[];
    for (final game in _games) {
      if (game.title.toLowerCase().contains(_query)) {
        matches.add(game);
      }
    }

    // Sort the matches so switching back to Featured restores the API order.
    switch (sort) {
      case GameSort.featured:
        break;
      case GameSort.lowestPrice:
        matches.sort((a, b) => a.salePrice.compareTo(b.salePrice));
      case GameSort.biggestDiscount:
        matches.sort((a, b) => b.discount.compareTo(a.discount));
    }
    return matches;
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

  Future<void> loadOnce() {
    if (_started) return Future<void>.value();
    return refresh();
  }

  Future<void> refresh() {
    final currentRequest = _request;
    if (currentRequest != null) return currentRequest;

    // Save the Future before _load can notify listeners and trigger another refresh.
    final newRequest = Future<void>.microtask(_load).whenComplete(() {
      _request = null;
    });
    _request = newRequest;
    return newRequest;
  }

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

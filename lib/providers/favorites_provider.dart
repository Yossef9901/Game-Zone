import 'package:flutter/foundation.dart';

import '../models/game_model.dart';
import '../services/storage_service.dart';

class FavoritesProvider extends ChangeNotifier {
  FavoritesProvider(this._storage)
    : _games = {
        for (final game in _storage.readGames('favorites')) game.id: game,
      };

  final StorageService _storage;
  final Map<String, Game> _games;

  List<Game> get games => _games.values.toList();
  bool contains(String gameId) => _games.containsKey(gameId);

  Future<void> toggle(Game game) async {
    if (contains(game.id)) {
      _games.remove(game.id);
    } else {
      _games[game.id] = game;
    }

    // Rebuild the UI immediately, then persist the new list.
    notifyListeners();
    await _storage.saveGames('favorites', games);
  }
}

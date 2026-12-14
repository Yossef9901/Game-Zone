import 'package:flutter/foundation.dart';

import '../models/game_model.dart';
import '../services/storage_service.dart';

class CartProvider extends ChangeNotifier {
  CartProvider(this._storage)
    : _games = {for (final game in _storage.readGames('cart')) game.id: game};

  final StorageService _storage;
  final Map<String, Game> _games;

  List<Game> get games => _games.values.toList();
  int get count => _games.length;
  bool contains(String gameId) => _games.containsKey(gameId);

  // Add prices in cents to avoid rounding each step of a dollar total.
  double get total {
    var totalCents = 0;
    for (final game in _games.values) {
      totalCents += (game.salePrice * 100).round();
    }
    return totalCents / 100;
  }

  Future<void> add(Game game) async {
    if (contains(game.id)) return;
    _games[game.id] = game;
    await _notifyAndSave();
  }

  Future<void> remove(String gameId) async {
    if (_games.remove(gameId) != null) {
      await _notifyAndSave();
    }
  }

  Future<void> clear() async {
    // Keep the cart visible if saving the completed checkout fails.
    await _storage.saveGames('cart', []);
    _games.clear();
    notifyListeners();
  }

  Future<void> _notifyAndSave() async {
    notifyListeners();
    await _storage.saveGames('cart', games);
  }
}

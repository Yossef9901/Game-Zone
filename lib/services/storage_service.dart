import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_model.dart';

class StorageService {
  const StorageService(this._preferences);

  final SharedPreferences _preferences;

  static Future<StorageService> open() async =>
      StorageService(await SharedPreferences.getInstance());

  // An empty email represents a guest. A missing key represents logout.
  // Keep the original key so installations from the first version can upgrade.
  String? get sessionEmail {
    final value = _preferences.get('demoEmail');
    return value is String ? value : null;
  }

  bool? get prefersDark {
    final value = _preferences.get('prefersDark');
    return value is bool ? value : null;
  }

  Future<void> saveTheme(bool isDark) async {
    if (!await _preferences.setBool('prefersDark', isDark)) {
      throw StateError('Could not save the theme');
    }
  }

  Future<void> signIn(String email) async {
    if (!await _preferences.setString('demoEmail', email)) {
      throw StateError('Could not save the demo session');
    }
  }

  Future<void> signOut() async {
    if (!await _preferences.remove('demoEmail')) {
      throw StateError('Could not remove the demo session');
    }
  }

  List<Game> readGames(String key) {
    final value = _preferences.get(key);
    final saved = value is List ? value.whereType<String>() : const <String>[];
    final games = <Game>[];
    for (final entry in saved) {
      try {
        final data = jsonDecode(entry);
        if (data is Map<String, dynamic>) games.add(Game.fromJson(data));
      } on FormatException {
        // Skip a damaged record and restore the rest.
        continue;
      }
    }
    return games;
  }

  Future<void> saveGames(String key, List<Game> games) async {
    final records = games.map((game) => jsonEncode(game.toJson())).toList();
    if (!await _preferences.setStringList(key, records)) {
      throw StateError('Could not save $key');
    }
  }
}

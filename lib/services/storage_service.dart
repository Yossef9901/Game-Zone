import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_model.dart';

class StorageService {
  const StorageService(this._preferences);

  // Keep the original session key so existing installations can upgrade.
  static const _sessionKey = 'demoEmail';
  static const _themeKey = 'prefersDark';

  final SharedPreferences _preferences;

  static Future<StorageService> open() async {
    final preferences = await SharedPreferences.getInstance();
    return StorageService(preferences);
  }

  // An empty email represents a guest. A missing key represents logout.
  String? get sessionEmail {
    final value = _preferences.get(_sessionKey);
    return value is String ? value : null;
  }

  bool? get prefersDark {
    final value = _preferences.get(_themeKey);
    return value is bool ? value : null;
  }

  Future<void> saveTheme(bool isDark) async {
    final saved = await _preferences.setBool(_themeKey, isDark);
    if (!saved) {
      throw StateError('Could not save the theme');
    }
  }

  Future<void> signIn(String email) async {
    final saved = await _preferences.setString(_sessionKey, email);
    if (!saved) {
      throw StateError('Could not save the demo session');
    }
  }

  Future<void> signOut() async {
    final removed = await _preferences.remove(_sessionKey);
    if (!removed) {
      throw StateError('Could not remove the demo session');
    }
  }

  List<Game> readGames(String key) {
    final records = _preferences.get(key);
    final games = <Game>[];
    if (records is! List) return games;

    for (final entry in records) {
      if (entry is! String) continue;
      try {
        final data = jsonDecode(entry);
        if (data is Map<String, dynamic>) {
          games.add(Game.fromJson(data));
        }
      } on FormatException {
        // Skip a damaged record and restore the rest.
        continue;
      }
    }
    return games;
  }

  Future<void> saveGames(String key, List<Game> games) async {
    final records = <String>[];
    for (final game in games) {
      records.add(jsonEncode(game.toJson()));
    }
    final saved = await _preferences.setStringList(key, records);
    if (!saved) {
      throw StateError('Could not save $key');
    }
  }
}

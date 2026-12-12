import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.dark;
  late StorageService _storage;

  ThemeMode get mode => _mode;
  bool get isDark => _mode == ThemeMode.dark;

  void restore(StorageService storage) {
    _storage = storage;
    if (storage.prefersDark == false) {
      _mode = ThemeMode.light;
      notifyListeners();
    }
  }

  Future<void> setDark(bool dark) async {
    if (dark == isDark) return;
    final previous = _mode;
    _mode = dark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    try {
      await _storage.saveTheme(dark);
    } catch (_) {
      _mode = previous;
      notifyListeners();
      rethrow;
    }
  }
}

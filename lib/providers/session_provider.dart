import 'package:flutter/foundation.dart';

import '../services/storage_service.dart';

class SessionProvider extends ChangeNotifier {
  bool _ready = false;
  String? _email;
  late StorageService _storage;

  bool get ready => _ready;
  bool get signedIn => _email != null;
  bool get isGuest => _email == '';
  String? get email => _email;
  StorageService get storage => _storage;

  static bool isValidEmail(String email) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);

  void restore(StorageService storage) {
    _storage = storage;
    final saved = storage.sessionEmail;
    if (saved != null && (saved.isEmpty || isValidEmail(saved))) _email = saved;
    _ready = true;
    notifyListeners();
  }

  Future<void> signIn(String email) async {
    final address = email.trim();
    if (!isValidEmail(address)) throw ArgumentError('Invalid email');
    await _startSession(address);
  }

  Future<void> continueAsGuest() => _startSession('');

  Future<void> _startSession(String email) async {
    await _storage.signIn(email);
    _email = email;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _storage.signOut();
    _email = null;
    notifyListeners();
  }
}

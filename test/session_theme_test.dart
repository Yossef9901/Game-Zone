import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_zone/providers/session_provider.dart';
import 'package:game_zone/providers/theme_provider.dart';
import 'package:game_zone/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test(
    'guest and email sessions restore and logout clears only the session',
    () async {
      SharedPreferences.setMockInitialValues({
        'favorites': ['saved'],
        'cart': ['cart'],
        'prefersDark': false,
      });
      final storage = await StorageService.open();
      final session = SessionProvider()..restore(storage);
      expect(session.signedIn, isFalse);
      await session.continueAsGuest();
      final restarted = SessionProvider()..restore(storage);
      expect(restarted.isGuest, isTrue);
      await restarted.signIn(' student@example.com ');
      final signedIn = SessionProvider()..restore(storage);
      expect(signedIn.email, 'student@example.com');
      await signedIn.signOut();
      expect((SessionProvider()..restore(storage)).signedIn, isFalse);
      final preferences = await SharedPreferences.getInstance();
      expect(preferences.getStringList('favorites'), ['saved']);
      expect(preferences.getStringList('cart'), ['cart']);
      expect(storage.prefersDark, isFalse);
      session.dispose();
      restarted.dispose();
      signedIn.dispose();
    },
  );

  test('invalid preferences safely fall back to signed-out and dark', () async {
    SharedPreferences.setMockInitialValues({
      'demoEmail': 42,
      'prefersDark': 'false',
      'cart': true,
    });
    final storage = await StorageService.open();
    final session = SessionProvider()..restore(storage);
    final themes = ThemeProvider()..restore(storage);
    expect(session.signedIn, isFalse);
    expect(themes.mode, ThemeMode.dark);
    expect(storage.readGames('cart'), isEmpty);
    session.dispose();
    themes.dispose();
  });

  test('theme switches immediately and restores the saved choice', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.open();
    final themes = ThemeProvider()..restore(storage);
    var notifications = 0;
    themes.addListener(() => notifications++);
    final saved = themes.setDark(false);
    expect(themes.mode, ThemeMode.light);
    expect(notifications, 1);
    await saved;
    final restored = ThemeProvider()..restore(storage);
    expect(restored.mode, ThemeMode.light);
    await restored.setDark(true);
    expect(storage.prefersDark, isTrue);
    restored.dispose();
    themes.dispose();
  });
}

import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const logoAsset = 'assets/images/gamezone_logo.png';
  static const bannerColors = [Color(0xFF39246B), Color(0xFF231743)];
  static const bannerForeground = Color(0xFFF1EAFF);
  static const green = Color(0xFFACF1C6);
  static const discountForeground = Color(0xFF102F23);

  static final dark = _build(
    Brightness.dark,
    background: const Color(0xFF0E1020),
    panel: const Color(0xFF191C31),
    primary: const Color(0xFFC7B5FF),
    onPrimary: const Color(0xFF21113F),
    muted: const Color(0xFFB6BDD8),
    tint: const Color(0xFF38285D),
  );

  static final light = _build(
    Brightness.light,
    background: const Color(0xFFF5F3FB),
    panel: Colors.white,
    primary: const Color(0xFF5A389B),
    onPrimary: Colors.white,
    muted: const Color(0xFF514864),
    tint: const Color(0xFFECE3FF),
  );

  static ThemeData _build(
    Brightness brightness, {
    required Color background,
    required Color panel,
    required Color primary,
    required Color onPrimary,
    required Color muted,
    required Color tint,
  }) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF8F67F7),
          brightness: brightness,
        ).copyWith(
          primary: primary,
          onPrimary: onPrimary,
          surface: panel,
          onSurfaceVariant: muted,
          primaryContainer: tint,
          onPrimaryContainer: primary,
        );
    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    return base.copyWith(
      scaffoldBackgroundColor: background,
      textTheme: base.textTheme.copyWith(
        displaySmall: base.textTheme.displaySmall?.copyWith(
          fontWeight: FontWeight.w800,
        ),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w800,
        ),
        headlineSmall: base.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w800,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: scheme.onSurface,
        scrolledUnderElevation: 0,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: panel,
        selectedItemColor: primary,
        unselectedItemColor: muted,
      ),
      cardTheme: CardThemeData(
        color: panel,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(18)),
          side: brightness == Brightness.light
              ? BorderSide(color: scheme.outlineVariant)
              : BorderSide.none,
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: panel,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: brightness == Brightness.light
              ? BorderSide(color: scheme.outlineVariant)
              : BorderSide.none,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      dialogTheme: DialogThemeData(backgroundColor: panel),
    );
  }
}

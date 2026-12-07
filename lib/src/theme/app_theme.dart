import 'package:flutter/material.dart';

class AppPalette {
  final Color background;
  final Color surface;
  final Color surfaceLight;
  final Color primary;
  final Color secondary;
  final Color onGold;
  final Color text;
  final Color textMuted;
  final Color border;

  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceLight,
    required this.primary,
    required this.secondary,
    required this.onGold,
    required this.text,
    required this.textMuted,
    required this.border,
  });

  static AppPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;

  static const AppPalette dark = AppPalette(
    background: Color(0xFF0F0C07),
    surface: Color(0xFF1A160D),
    surfaceLight: Color(0xFF2A2415),
    primary: Color(0xFFD4AF37),
    secondary: Color(0xFFF5D76E),
    onGold: Color(0xFF1C1608),
    text: Color(0xFFF3EFE4),
    textMuted: Color(0xFFA89F88),
    border: Color(0x1AFFFFFF),
  );

  static const AppPalette light = AppPalette(
    background: Color(0xFFF7F3EA),
    surface: Color(0xFFFFFFFF),
    surfaceLight: Color(0xFFEFE8D6),
    primary: Color(0xFFA88420),
    secondary: Color(0xFFC9A845),
    onGold: Color(0xFF221A06),
    text: Color(0xFF211C10),
    textMuted: Color(0xFF6F6852),
    border: Color(0x14000000),
  );

  LinearGradient get gradient => LinearGradient(
        colors: [primary, secondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}

class AppTheme {
  static ThemeData build(Brightness brightness) {
    final palette =
        brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: palette.background,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: palette.primary,
        onPrimary: palette.onGold,
        secondary: palette.secondary,
        onSecondary: palette.onGold,
        surface: palette.surface,
        onSurface: palette.text,
        onSurfaceVariant: palette.textMuted,
        error: brightness == Brightness.dark
            ? const Color(0xFFBA1A1A)
            : const Color(0xFFB3261E),
        onError: brightness == Brightness.dark
            ? Colors.white
            : const Color(0xFF601410),
      ),
    );
    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: palette.text,
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: palette.border),
        ),
      ),
    );
  }

  static ThemeData dark() => build(Brightness.dark);

  static ThemeData light() => build(Brightness.light);
}

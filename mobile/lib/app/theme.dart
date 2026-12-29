import "package:flutter/material.dart";

enum Appearance {
  light(Brightness.light, Color(0xFFFFFFFF)),
  dark(Brightness.dark, Color(0xFF0B0A0E));

  const Appearance(this.brightness, this.surface);

  static const seed = Color(0xFFB026FF);

  static const onSeed = Color(0xFFFFFFFF);

  final Brightness brightness;

  final Color surface;

  ThemeData get theme {
    final palette = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.vibrant,
      primary: seed,
      onPrimary: onSeed,
      surface: surface,
    );
    return ThemeData(
      colorScheme: palette,
      useMaterial3: true,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: palette.primary,
        foregroundColor: palette.onPrimary,
      ),
    );
  }
}

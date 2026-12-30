import "dart:math";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:ownsecret/app/motion.dart";

enum Appearance {
  light(
    brightness: Brightness.light,
    ground: Color(0xFFF3F1F6),
    card: Color(0xFFFFFFFF),
    hush: Color(0xFFECE8F2),
    ink: Color(0xFF1D1626),
    soft: Color(0xFF6B6279),
    said: Color(0xFF9A12E6),
    wrong: Color(0xFFFFE1E1),
    onWrong: Color(0xFF7A1020),
    shadow: Color(0x401D1626),
    flavours: (
      ground: (0.9, 0.085),
      ink: (0.31, 0.1),
      soft: (0.47, 0.1),
      tile: (0.955, 0.04),
    ),
  ),
  dark(
    brightness: Brightness.dark,
    ground: Color(0xFF0D0B11),
    card: Color(0xFF1A1720),
    hush: Color(0xFF26212F),
    ink: Color(0xFFF6F2FB),
    soft: Color(0xFFA29AB0),
    said: Color(0xFFD58CFF),
    wrong: Color(0xFF44191F),
    onWrong: Color(0xFFFFD9DB),
    shadow: Color(0x66000000),
    flavours: (
      ground: (0.78, 0.115),
      ink: (0.24, 0.07),
      soft: (0.38, 0.08),
      tile: (0.86, 0.08),
    ),
  );

  const Appearance({
    required this.brightness,
    required this.ground,
    required this.card,
    required this.hush,
    required this.ink,
    required this.soft,
    required this.said,
    required this.wrong,
    required this.onWrong,
    required this.shadow,
    required this.flavours,
  });

  factory Appearance.of(BuildContext context) =>
      switch (Theme.of(context).brightness) {
        Brightness.light => light,
        Brightness.dark => dark,
      };

  static const seed = Color(0xFFB026FF);

  static const onSeed = Color(0xFFFFFFFF);

  final Brightness brightness;

  final Color ground;

  final Color card;

  final Color hush;

  final Color ink;

  final Color soft;

  final Color said;

  final Color wrong;

  final Color onWrong;

  final Color shadow;

  final ({Tone ground, Tone ink, Tone soft, Tone tile}) flavours;

  Flavour flavour(String name) => flavourAt(FlavourHue.hueOf(name));

  Flavour flavourAt(double hue) => (
    ground: flavours.ground.at(hue),
    ink: flavours.ink.at(hue),
    soft: flavours.soft.at(hue),
    tile: flavours.tile.at(hue),
  );

  SystemUiOverlayStyle get system =>
      (this == light ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light)
          .copyWith(
            statusBarColor: ground.withValues(alpha: 0),
            systemNavigationBarColor: ground,
          );

  ColorScheme get _palette =>
      ColorScheme.fromSeed(
        seedColor: seed,
        brightness: brightness,
        dynamicSchemeVariant: DynamicSchemeVariant.vibrant,
        primary: seed,
        onPrimary: onSeed,
        surface: ground,
        onSurface: ink,
        onSurfaceVariant: soft,
        error: onWrong,
        errorContainer: wrong,
        onErrorContainer: onWrong,
      ).copyWith(
        surfaceContainerLowest: card,
        surfaceContainerLow: card,
        surfaceContainer: card,
        surfaceContainerHigh: card,
        surfaceContainerHighest: hush,
      );

  ThemeData get theme {
    final words = Lettering.words(ink: ink, soft: soft);
    return ThemeData(
      colorScheme: _palette,
      scaffoldBackgroundColor: ground,
      canvasColor: card,
      fontFamily: Lettering.family,
      textTheme: words,
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: Rounding.card.all),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ink,
          textStyle: words.labelLarge,
          minimumSize: const Size(48, 48),
          shape: const StadiumBorder(),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: ground,
        modalBackgroundColor: ground,
        constraints: BoxConstraints(maxWidth: Space.column.size),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Rounding.head.corner),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        contentTextStyle: words.bodyMedium?.copyWith(color: ground),
        insetPadding: EdgeInsets.fromLTRB(
          Space.edge.size,
          0,
          Space.edge.size,
          Space.underDock.size,
        ),
        shape: RoundedRectangleBorder(borderRadius: Rounding.tile.all),
      ),
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          for (final platform in TargetPlatform.values)
            platform: const QuietTransitions(),
        },
      ),
    );
  }
}

typedef Tone = (double lightness, double colourfulness);

typedef Flavour = ({Color ground, Color ink, Color soft, Color tile});

extension FlavourHue on Flavour {
  static const _first = 330.0;

  static const _turn = 30.0;

  static double hueAt(int place) => (_first + place * _turn) % 360;

  static double hueOf(String name) =>
      name.codeUnits.fold(
        0x811C9DC5,
        (held, unit) => ((held ^ unit) * 0x01000193) & 0xFFFFFFFF,
      ) %
      360;
}

// The numbers are those of OKLCH, in which equal lightness looks equally light
// whatever the hue is, so that one pair of tones reads on every flavour.
extension Toned on Tone {
  Color at(double hue) {
    final (lightness, colourfulness) = this;
    final angle = hue * pi / 180;
    final a = colourfulness * cos(angle);
    final b = colourfulness * sin(angle);
    final long = _cube(lightness + 0.3963377774 * a + 0.2158037573 * b);
    final medium = _cube(lightness - 0.1055613458 * a - 0.0638541728 * b);
    final short = _cube(lightness - 0.0894841775 * a - 1.2914855480 * b);
    return Color.from(
      alpha: 1,
      red: _shown(
        4.0767416621 * long - 3.3077115913 * medium + 0.2309699292 * short,
      ),
      green: _shown(
        -1.2684380046 * long + 2.6097574011 * medium - 0.3413193965 * short,
      ),
      blue: _shown(
        -0.0041960863 * long - 0.7034186147 * medium + 1.7076147010 * short,
      ),
    );
  }

  static double _cube(double root) => root * root * root;

  static double _shown(double linear) => switch (linear.clamp(0.0, 1.0)) {
    final double low when low <= 0.0031308 => low * 12.92,
    final double high => 1.055 * pow(high, 1 / 2.4) - 0.055,
  };
}

enum Rounding {
  tile(17),
  bigTile(20),
  card(26),
  dock(30),
  head(36);

  const Rounding(this.size);

  final double size;

  Radius get corner => Radius.circular(size);

  BorderRadius get all => BorderRadius.all(corner);
}

enum Space {
  between(8),
  dock(10),
  row(14),
  edge(16),
  inside(20),
  section(26),
  top(28),
  tile(46),
  bigTile(56),
  control(60),
  underDock(130),
  head(200),
  column(430);

  const Space(this.size);

  final double size;
}

enum Lettering {
  title(34, FontWeight.w600, -0.025, 1.15),
  heading(32, FontWeight.w600, -0.025, 1.15),
  code(48, FontWeight.w600, 0.04, 1.2),
  question(26, FontWeight.w600, -0.02, 1.2),
  pile(23, FontWeight.w600, -0.015, 1.3),
  value(19, FontWeight.w400, 0, 1.35),
  name(17, FontWeight.w500, 0, 1.35),
  text(17, FontWeight.w400, 0, 1.35),
  section(15, FontWeight.w500, 0, 1.35),
  under(14.5, FontWeight.w400, 0, 1.35);

  const Lettering(this.size, this.weight, this.spacing, this.height);

  static const family = "Rubik";

  static const typewriter = [
    "ui-monospace",
    "SF Mono",
    "Menlo",
    "Roboto Mono",
    "monospace",
    family,
  ];

  static const typewriterSize = 17.5;

  final double size;

  final FontWeight weight;

  final double spacing;

  final double height;

  TextStyle drawn(Color colour) => TextStyle(
    color: colour,
    fontFamily: family,
    fontSize: size,
    fontWeight: weight,
    letterSpacing: size * spacing,
    height: height,
  );

  static TextStyle? secret(TextStyle? from) => from?.copyWith(
    fontFamily: typewriter.first,
    fontFamilyFallback: typewriter,
    fontSize: typewriterSize,
  );

  static TextTheme words({required Color ink, required Color soft}) =>
      TextTheme(
        displaySmall: code.drawn(ink),
        headlineLarge: title.drawn(ink),
        headlineMedium: heading.drawn(ink),
        headlineSmall: question.drawn(ink),
        titleLarge: pile.drawn(ink),
        titleMedium: name.drawn(ink),
        titleSmall: section.drawn(soft),
        bodyLarge: text.drawn(ink),
        bodyMedium: text.drawn(ink),
        bodySmall: under.drawn(soft),
        labelLarge: name.drawn(ink),
        labelMedium: value.drawn(ink),
      );
}

import 'package:material_ui/material_ui.dart';

/// App name and contact details in one place, so the final brand name
/// only needs changing here (plus the store listings).
class AppInfo {
  static const name = 'Book Worm';
  static const tagline = 'Big books, simple ideas';
  static const supportEmail = 'support@example.com'; // TODO: real address
  static const website = 'https://example.com'; // TODO: real website
  static const disclaimer =
      'Independent summary written in our own words. Not affiliated with, '
      'or endorsed by, the author or publisher. Buy the full book to get '
      'every story, detail and example.';
}

const _seed = Color(0xFF2E7D5B);

ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(seedColor: _seed, brightness: brightness);
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: brightness == Brightness.light
        ? const Color(0xFFFBF8F3)
        : null,
    appBarTheme: const AppBarTheme(centerTitle: false),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}

/// Comfortable reading text.
TextStyle readingStyle(BuildContext context) =>
    Theme.of(context).textTheme.bodyLarge!.copyWith(fontSize: 18, height: 1.6);

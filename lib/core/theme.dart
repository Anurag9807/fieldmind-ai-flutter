import 'package:material_ui/material_ui.dart';

const ink = Color(0xFF0F3D3E);
const signal = Color(0xFFF2A93B);

ThemeData appTheme(Brightness b) {
  final dark = b == Brightness.dark;
  final scheme = ColorScheme.fromSeed(seedColor: ink, brightness: b).copyWith(
    primary: dark ? const Color(0xFF7FD1C7) : ink,
    onPrimary: dark ? const Color(0xFF06302F) : Colors.white,
    surface: dark ? const Color(0xFF101718) : const Color(0xFFF4F7F7),
    surfaceContainer: dark ? const Color(0xFF182223) : Colors.white,
    outlineVariant: dark ? const Color(0xFF2A3738) : const Color(0xFFDDE6E5),
  );
  TextStyle t(double s, [FontWeight w = FontWeight.w400]) =>
      TextStyle(fontSize: s, fontWeight: w, color: scheme.onSurface, height: 1.35);

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    textTheme: TextTheme(
      headlineSmall: t(18, FontWeight.w700),
      titleMedium: t(14, FontWeight.w600),
      titleSmall: t(12.5, FontWeight.w600),
      bodyLarge: t(13),
      bodyMedium: t(12),
      bodySmall: t(11).copyWith(color: scheme.onSurfaceVariant),
      labelLarge: t(12, FontWeight.w600),
      labelMedium: t(11, FontWeight.w500),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 62,
      backgroundColor: scheme.surfaceContainer,
      labelTextStyle: WidgetStatePropertyAll(t(10.5, FontWeight.w600)),
    ),
  );
}

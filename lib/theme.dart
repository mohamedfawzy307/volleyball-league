import 'package:material_ui/material_ui.dart';

/// ألوان التطبيق: ورقي دافئ مع أخضر غامق ولمسة كهرمانية.
const Color kInk = Color(0xFF1C2B2B);
const Color kInkSoft = Color(0xFF5C6B6B);
const Color kPrimary = Color(0xFF0F5B57);
const Color kPrimaryDark = Color(0xFF0A3F3C);
const Color kAccent = Color(0xFFDFA03C);
const Color kPage = Color(0xFFFAF7F1);
const Color kCard = Color(0xFFFFFFFF);
const Color kLine = Color(0xFFE6E0D5);
const Color kWin = Color(0xFF2E7D32);
const Color kLoss = Color(0xFFC0392B);
const Color kDanger = Color(0xFFB3261E);

ThemeData buildTheme() {
  final ColorScheme scheme = ColorScheme.fromSeed(
    seedColor: kPrimary,
  ).copyWith(
    primary: kPrimary,
    secondary: kAccent,
    surface: kCard,
    error: kLoss,
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: kPage,
    fontFamily: 'Tajawal',
    appBarTheme: const AppBarThemeData(
      backgroundColor: kPage,
      foregroundColor: kInk,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'Tajawal',
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: kInk,
      ),
    ),
  );
}

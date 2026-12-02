import 'package:material_ui/material_ui.dart';
import 'chat_colors.dart';

class ChatTheme {
  static ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ChatColors.darkBackground,
    primaryColor: ChatColors.accent,

    appBarTheme: const AppBarTheme(
      backgroundColor: ChatColors.darkAppBar,
      foregroundColor: ChatColors.darkText,
      elevation: 0,
    ),

    cardColor: ChatColors.darkAiBubble,

    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: ChatColors.darkInputBackground,
      border: OutlineInputBorder(),
    ),
  );

  static ThemeData light = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: ChatColors.lightBackground,
    primaryColor: ChatColors.accent,

    appBarTheme: const AppBarTheme(
      backgroundColor: ChatColors.lightAppBar,
      foregroundColor: ChatColors.lightText,
      elevation: 0,
    ),

    cardColor: ChatColors.lightAiBubble,

    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: ChatColors.lightInputBackground,
      border: OutlineInputBorder(),
    ),
  );
}
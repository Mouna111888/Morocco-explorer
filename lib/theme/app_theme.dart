import 'package:flutter/material.dart';
import '../widgets/zellige.dart';

class AppTheme {
  static const Color background = Color(0xFFFAF3E8); // crème
  static const Color darkRed = Color(0xFF3B0A0D);

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: kRed,
      primary: kRed,
      secondary: kGold,
      surface: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,

      // Barre du haut
      appBarTheme: const AppBarTheme(
        backgroundColor: kRed,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),

      // Boutons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kRed,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      // Barre de navigation du bas
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: kGold.withValues(alpha: 0.35),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),

      // Sliders (écran Préférences)
      sliderTheme: SliderThemeData(
        activeTrackColor: kRed,
        thumbColor: kRed,
        inactiveTrackColor: kGold.withValues(alpha: 0.3),
      ),

      // Menu de langue
      popupMenuTheme: const PopupMenuThemeData(
        color: Colors.white,
        textStyle: TextStyle(color: Colors.black87, fontSize: 15),
      ),
    );
  }
}
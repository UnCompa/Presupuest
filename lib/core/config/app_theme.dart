import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppTheme {
  final String headingFontFamily = 'Fraunces';
  final String bodyFontFamily = 'Sora';

  //Light Theme
  final Color primaryColor = const Color(0xFF2563EB);
  final Color secondaryColor = const Color(0xFF2563EB);
  final Color accentColor = const Color(0xFF2563EB);

  final Color backgroundColor = const Color(0xFF0F172A);
  final Color surfaceColor = const Color(0xFF1E293B);
  final Color textColor = const Color(0xFFF8FAFC);

  //Dark Theme
  final Color primaryDarkColor = const Color(0xFF2563EB);
  final Color secondaryDarkColor = const Color(0xFF2563EB);
  final Color accentDarkColor = const Color(0xFF2563EB);

  final Color backgroundDarkColor = const Color(0xFF0F172A);
  final Color surfaceDarkColor = const Color(0xFF1E293B);
  final Color textDarkColor = const Color(0xFFF8FAFC);

  ShadThemeData get lightTheme {
    return ShadThemeData(
      brightness: Brightness.light,
      colorScheme: ShadZincColorScheme.light(
        background: backgroundColor,
        foreground: textColor,
        card: surfaceColor,
        cardForeground: textColor,
        popover: surfaceColor,
        popoverForeground: textColor,
        primary: primaryColor,
        primaryForeground: textColor,
        secondary: secondaryColor,
        secondaryForeground: textColor,
        accent: accentColor,
        accentForeground: textColor,
        border: surfaceColor,
        input: surfaceColor,
      ),
      textTheme: ShadTextTheme(
        family: bodyFontFamily,
        h1Large: TextStyle(fontFamily: headingFontFamily),
        h1: TextStyle(fontFamily: headingFontFamily),
        h2: TextStyle(fontFamily: headingFontFamily),
        h3: TextStyle(fontFamily: headingFontFamily),
        h4: TextStyle(fontFamily: headingFontFamily),
      ),
    );
  }

  ShadThemeData get darkTheme {
    return ShadThemeData(
      brightness: Brightness.dark,
      colorScheme: ShadZincColorScheme.dark(
        background: backgroundDarkColor,
        foreground: textDarkColor,
        card: surfaceDarkColor,
        cardForeground: textDarkColor,
        popover: surfaceDarkColor,
        popoverForeground: textDarkColor,
        primary: primaryDarkColor,
        primaryForeground: textDarkColor,
        secondary: secondaryDarkColor,
        secondaryForeground: textDarkColor,
        accent: accentDarkColor,
        accentForeground: textDarkColor,
        border: surfaceDarkColor,
        input: surfaceDarkColor,
      ),
      textTheme: ShadTextTheme(
        family: bodyFontFamily,
        h1Large: TextStyle(fontFamily: headingFontFamily),
        h1: TextStyle(fontFamily: headingFontFamily),
        h2: TextStyle(fontFamily: headingFontFamily),
        h3: TextStyle(fontFamily: headingFontFamily),
        h4: TextStyle(fontFamily: headingFontFamily),
      ),
    );
  }
}


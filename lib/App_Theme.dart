import 'utils/SizeConfig.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // LIGHT COLORS
  static const Color _lightIconColor = Colors.blueGrey;
  static const Color _lightPrimaryColor = Colors.white;
  static const Color _lightPrimaryVariantColor = Colors.blue;
  static const Color _lightSecondaryColor = Colors.blue;
  static const Color _lightOnPrimaryColor = Colors.black;
  static const Color _lightPrimaryIconThemeColor = Colors.red;
  static const Color _lightButtonTextColor = Colors.white;
  static const Color _lightButtonColor = Colors.red;
  static const Color _lightButtonSplashColor = Colors.blue;
  static const Color _lightAppBarTextColor = Colors.white;
  static const Color _lightDividerColor = Colors.grey;
  static const Color _lightCardColor = Colors.white70;
  static const Color _lightShadowColor = Colors.grey;

  // DARK COLORS
  static Color _darkIconColor = Colors.white;
  static const Color _darkPrimaryColor = Colors.black;
  static Color _darkPrimaryVariantColor = Colors.grey.shade800;
  static const Color _darkSecondaryColor = Colors.white;
  static const Color _darkOnPrimaryColor = Colors.white;
  static const Color _darkPrimaryIconThemeColor = Colors.red;
  static const Color _darkButtonTextColor = Colors.white;
  static const Color _darkButtonColor = Colors.red;
  static const Color _darkButtonSplashColor = Colors.blue;
  static const Color _darkAppBarTextColor = Colors.white;
  static const Color _darkDividerColor = Colors.white;
  static const Color _darkCardColor = Colors.grey;
  static const Color _darkShadowColor = Colors.white70;

  // ================= LIGHT THEME =================
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: _lightPrimaryColor,

    colorScheme: const ColorScheme.light(
      primary: _lightPrimaryColor,
      secondary: _lightSecondaryColor,
      onPrimary: _lightOnPrimaryColor,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: _lightPrimaryVariantColor,
      elevation: 8.0,
      iconTheme: const IconThemeData(color: _lightPrimaryColor),
      titleTextStyle: GoogleFonts.lobster(
        color: _lightAppBarTextColor,
        fontSize: 20,
      ),
    ),

    iconTheme: const IconThemeData(color: _lightIconColor),
    primaryIconTheme:
        const IconThemeData(color: _lightPrimaryIconThemeColor),

    textTheme: _lightTextTheme,

    // ✅ NEW BUTTON SYSTEM
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _lightButtonColor,
        foregroundColor: _lightButtonTextColor,
        splashFactory: InkRipple.splashFactory,
        textStyle: _lightButtonTextTextStyle,
      ),
    ),

    canvasColor: _lightPrimaryColor,
    dividerColor: _lightDividerColor,

    // ✅ FIXED
    cardTheme: _lightCardTheme,

    inputDecorationTheme: _lightInputDecorationTheme,

    // ✅ FIXED cursor
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: _lightPrimaryVariantColor,
    ),
  );

  // ================= LIGHT INPUT =================
  static final InputDecorationTheme _lightInputDecorationTheme =
      InputDecorationTheme(
    enabledBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: _lightPrimaryVariantColor),
    ),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: _lightPrimaryVariantColor),
    ),
    hintStyle: GoogleFonts.ptSans(
      textStyle: _lightScreenBodyText1TextStyle,
    ),
  );

  // ================= LIGHT TEXT =================
  static final TextTheme _lightTextTheme = TextTheme(
    headlineLarge:
        GoogleFonts.oswald(textStyle: _lightScreenHeading1TextStyle),
    bodyLarge:
        GoogleFonts.ptSans(textStyle: _lightScreenBodyText1TextStyle),
    titleMedium:
        GoogleFonts.ptSans(textStyle: _lightScreenSubTitle1TextStyle),
    labelLarge:
        GoogleFonts.ptSans(textStyle: _lightButtonTextTextStyle),
  );

  static final TextStyle _lightButtonTextTextStyle = TextStyle(
    fontSize: 1.56 * SizeConfig.textMultiplier,
    color: _lightButtonTextColor,
  );

  static final TextStyle _lightScreenHeading1TextStyle = TextStyle(
    fontSize: 2.68 * SizeConfig.textMultiplier,
    fontWeight: FontWeight.bold,
    color: _lightOnPrimaryColor,
    letterSpacing: 1,
  );

  static final TextStyle _lightScreenBodyText1TextStyle = TextStyle(
    fontSize: 2.23 * SizeConfig.textMultiplier,
    color: _lightOnPrimaryColor,
    letterSpacing: .5,
  );

  static final TextStyle _lightScreenSubTitle1TextStyle = TextStyle(
    fontSize: 1.79 * SizeConfig.textMultiplier,
    color: _lightOnPrimaryColor,
    letterSpacing: .3,
  );

  // ✅ FIXED CardTheme → CardThemeData
  static const CardThemeData _lightCardTheme = CardThemeData(
    elevation: 6.0,
    color: _lightCardColor,
    shadowColor: _lightShadowColor,
  );

  // ================= DARK THEME =================
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: _darkPrimaryColor,

    colorScheme: const ColorScheme.dark(
      primary: _darkPrimaryColor,
      secondary: _darkSecondaryColor,
      onPrimary: _darkOnPrimaryColor,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: _darkPrimaryVariantColor,
      elevation: 8.0,
      iconTheme: const IconThemeData(color: _darkOnPrimaryColor),
      titleTextStyle: GoogleFonts.lobster(
        color: _darkAppBarTextColor,
        fontSize: 20,
      ),
    ),

    iconTheme: IconThemeData(color: _darkIconColor),
    primaryIconTheme:
        const IconThemeData(color: _darkPrimaryIconThemeColor),

    textTheme: _darkTextTheme,

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _darkButtonColor,
        foregroundColor: _darkButtonTextColor,
        textStyle: _darkButtonTextTextStyle,
      ),
    ),

    canvasColor: _darkPrimaryColor,
    dividerColor: _darkDividerColor,

    cardTheme: _darkCardTheme,

    inputDecorationTheme: _darkInputDecorationTheme,

    textSelectionTheme: TextSelectionThemeData(
      cursorColor: _darkPrimaryVariantColor,
    ),
  );

  // ================= DARK INPUT =================
  static final InputDecorationTheme _darkInputDecorationTheme =
      InputDecorationTheme(
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: _darkPrimaryVariantColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: _darkPrimaryVariantColor),
    ),
    hintStyle: GoogleFonts.ptSans(
      textStyle: _darkScreenBodyText1TextStyle,
    ),
  );

  // ================= DARK TEXT =================
  static final TextTheme _darkTextTheme = TextTheme(
    headlineLarge:
        GoogleFonts.oswald(textStyle: _darkScreenHeading1TextStyle),
    bodyLarge:
        GoogleFonts.ptSans(textStyle: _darkScreenBodyText1TextStyle),
    titleMedium:
        GoogleFonts.ptSans(textStyle: _darkScreenSubTitle1TextStyle),
    labelLarge:
        GoogleFonts.ptSans(textStyle: _darkButtonTextTextStyle),
  );

  static final TextStyle _darkScreenHeading1TextStyle =
      _lightScreenHeading1TextStyle.copyWith(
    color: _darkOnPrimaryColor,
  );

  static final TextStyle _darkScreenBodyText1TextStyle =
      _lightScreenBodyText1TextStyle.copyWith(
    color: _darkOnPrimaryColor,
  );

  static final TextStyle _darkScreenSubTitle1TextStyle =
      _lightScreenSubTitle1TextStyle.copyWith(
    color: _darkOnPrimaryColor,
  );

  static final TextStyle _darkButtonTextTextStyle =
      _lightButtonTextTextStyle.copyWith(
    color: _darkButtonTextColor,
  );

  // ✅ FIXED CardTheme → CardThemeData
 static CardThemeData get _darkCardTheme => _lightCardTheme.copyWith(
  color: _darkCardColor,
  shadowColor: _darkShadowColor,
);

}

import 'package:flutter/material.dart';

class Appcolor {
  static List<BoxShadow> boxShadow = [
    BoxShadow(
      color: const Color.fromARGB(186, 0, 0, 0).withOpacity(0.1),
      blurRadius: 3,
      offset: const Offset(
        0,
        0,
      ), 
    ),
  ];
  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,
    primary: Color.fromARGB(
      255,
      241,
      248,
      244,
    ), //Used for: AppBar, buttons, active elements
    onPrimary: Color(0xFF1E3A8A), //Used for: icons
    secondary:
        Colors.grey, //Used for: FAB, chips, highlights, switches (maybe not)
    onSecondary: Colors.green, //Color for text/icons on secondary(may be not)
    error: Colors.red, //Used for: error text, validation, alerts
    onError: Colors.redAccent, //Text/icon color shown on error background
    surface: Color(0xFFF1F7F5), //main screen background for Scaffold
    onSurface: Color(0xFFFFFFFF), //Text button color
    primaryContainer: Color(
      0xFFFFFFFF,
    ), //Used for: selected cards, containers, highlighted sections
    onTertiary: Colors.black,
    scrim: Colors.grey, //Used for: modal background dim, drawer shadow
    tertiary: Colors.blue, //Used for: extra highlights, special UI parts
    surfaceBright: Color.fromARGB(84, 212, 214, 218),
    primaryFixedDim: Color.fromARGB(255, 192, 219, 183),
    secondaryFixedDim: Color.fromARGB(255, 161, 173, 201),
    tertiaryFixedDim: Color.fromARGB(255, 204, 151, 151),
  );

  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color.fromRGBO(9, 12, 19, 1), //Used for: AppBar,
    onPrimary: Color(0xFF8DFF1A), //used for icon
    secondary: Colors.grey,
    onSecondary: Colors.green,
    error: Colors.red, //Used for: error text, validation, alerts
    onError: Colors.redAccent, //Text/icon color shown on error background
    surface: Color.fromRGBO(9, 12, 19, 1), //background
    onSurface: Color(0xFF2A2E34), //this is also use for container and button
    scrim: Colors.grey, //Used for: modal background dim, drawer shadow
    onTertiary: Colors.white,
    primaryContainer: Color(0xFF111827), //for container or card
    // primaryContainer: Color(0xFF2A2E34), //for container or card
    tertiary: Color(0xFF8DFF1A), //Used for: extra highlights, special UI parts
    surfaceBright: Color.fromARGB(255, 50, 55, 61),
    primaryFixedDim: Color(0xffEAF7E6),
    secondaryFixedDim: Color(0xffEAF0FF),
    tertiaryFixedDim: Color(0xffFFF0F0),

    
  );
  static final ThemeData lightthem = ThemeData(
    bottomAppBarTheme: BottomAppBarThemeData(color: Colors.white),

    useMaterial3: true,
    colorScheme: light,
    scaffoldBackgroundColor: light.surface,
    appBarTheme: AppBarThemeData(
      iconTheme: IconThemeData(color: light.onTertiary, size: 25),
    ),
    // iconTheme: IconThemeData(color: dark.onTertiary, size: 25),
  );
  static final ThemeData darkthem = ThemeData(
    bottomAppBarTheme: BottomAppBarThemeData(color: dark.primaryContainer),

    useMaterial3: true,
    colorScheme: dark,
    scaffoldBackgroundColor: Color(0xFF020617),
    // scaffoldBackgroundColor: dark.surface,
    appBarTheme: AppBarThemeData(
      iconTheme: IconThemeData(color: dark.onTertiary, size: 25),
    ),
  );
}

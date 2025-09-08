import 'package:flutter/material.dart';

class AppTheme {

  // Modo Light
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      scrolledUnderElevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: Color(0xff005EFF), 
      unselectedItemColor: Color(0xff505050),
      selectedIconTheme: IconThemeData(color: Color(0xff005EFF)),
      unselectedIconTheme: IconThemeData(color: Color(0xff505050)),
      showUnselectedLabels: true,
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(Color(0xffF5f5f5)),
      ),
    ),
  );


  // Modo Dark
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: const AppBarTheme(
      scrolledUnderElevation: 0,
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
    ),


    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: Color(0xff005EFF), 
      unselectedItemColor: Color(0xffD5D5D5), 
      selectedIconTheme: IconThemeData(color: Color(0xff005EFF)),
      unselectedIconTheme: IconThemeData(color: Color(0xffD5D5D5)),
      showUnselectedLabels: true,
    ),
  );
}

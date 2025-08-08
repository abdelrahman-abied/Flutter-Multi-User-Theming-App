import 'package:flutter/material.dart';
import 'package:flutter_user_theme_manager/strategy/user_model.dart';

// 2. Theme Definitions
final basicTheme = ThemeData(
  primarySwatch: Colors.blue,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.blue, // Example
    foregroundColor: Colors.white,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.black),
    bodyMedium: TextStyle(color: Colors.black),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.blue, // Button color
      backgroundColor: Colors.white, // Text color
    ),
  ),
);

final premiumTheme = ThemeData(
  primarySwatch: Colors.indigo,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Colors.grey[900],
  appBarTheme: const AppBarTheme(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.indigo, // Button color
      backgroundColor: Colors.white, // Text color
    ),
  ),
);
final adminTheme = ThemeData(
  primarySwatch: Colors.red,
  scaffoldBackgroundColor: Colors.black,
  appBarTheme: const AppBarTheme(backgroundColor: Colors.red, foregroundColor: Colors.white),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white),
    headlineSmall: TextStyle(color: Colors.white),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.red, // Button color
      backgroundColor: Colors.white, // Text color
    ),
  ),
);

// 3. Theme Selection Function
ThemeData getTheme(User? user) {
  switch (user?.type) {
    case UserType.admin:
      return adminTheme;
    case UserType.basic:
      return basicTheme;
    case UserType.premium:
      return premiumTheme;
    default:
      return basicTheme;
  }
}

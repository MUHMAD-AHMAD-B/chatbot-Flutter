import 'package:flutter/material.dart';

class AppColors {
  static const Color bgDark = Colors.black12;
  static  Color headerDark = Colors.grey.shade900;
  static  Color drawerHeader = Colors.grey.shade700;
  static final Color inputFill = Colors.grey.shade300;
  static final Color userBubble = Colors.blue.shade800;
  static const Color aiBubble = Colors.blueGrey;
  static const Color textWhite = Colors.white;
  static const Color textBlack = Colors.black;
}
ThemeData lightMode=ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    background: Colors.white,
    primary: Colors.black,
    secondary: Colors.black87
  )
);
ThemeData darkMode=ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primary: Colors.white,
    background: Colors.black,
    secondary: Colors.black87
  )
);
// class AppColors {
//   // Light theme colors
//   static const Color lightBg = Colors.white;
//   static const Color lightHeader = Colors.deepPurple;
//   static const Color lightDrawerHeader = Colors.grey.shade300;
//   static const Color lightInputFill = Colors.grey.shade200;
//   static const Color lightUser Bubble = Colors.blue.shade300;
//   static const Color lightAiBubble = Colors.blueGrey.shade100;
//   static const Color lightTextWhite = Colors.black;
//   static const Color lightTextBlack = Colors.black;
//
//   // Dark theme colors
//   static const Color darkBg = Colors.black;
//   static const Color darkHeader = Colors.grey.shade900;
//   static const Color darkDrawerHeader = Colors.grey.shade700;
//   static const Color darkInputFill = Colors.grey.shade800;
//   static const Color darkUser Bubble = Colors.blue.shade800;
//   static const Color darkAiBubble = Colors.blueGrey.shade600;
//   static const Color darkTextWhite = Colors.white;
//   static const Color darkTextBlack = Colors.white;
//
//   // Method to get colors based on theme mode
//   static Color getBackgroundColor(bool isDarkMode) {
//     return isDarkMode ? darkBg : lightBg;
//   }
//
//   static Color getHeaderColor(bool isDarkMode) {
//     return isDarkMode ? darkHeader : lightHeader;
//   }
//
//   static Color getDrawerHeaderColor(bool isDarkMode) {
//     return isDarkMode ? darkDrawerHeader : lightDrawerHeader;
//   }
//
//   static Color getInputFillColor(bool isDarkMode) {
//     return isDarkMode ? darkInputFill : lightInputFill;
//   }
//
//   static Color getUser BubbleColor(bool isDarkMode) {
//     return isDarkMode ? darkUser Bubble : lightUser Bubble;
//   }
//
//   static Color getAiBubbleColor(bool isDarkMode) {
//     return isDarkMode ? darkAiBubble : lightAiBubble;
//   }
//
//   static Color getTextColor(bool isDarkMode, bool isWhite) {
//     return isWhite ? (isDarkMode ? darkTextWhite : lightTextWhite) : (isDarkMode ? darkTextBlack : lightTextBlack);
//   }
// }
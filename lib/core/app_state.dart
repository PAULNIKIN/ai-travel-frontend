import 'package:flutter/material.dart';

class AppState {
  static final ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.light);
  static final ValueNotifier<int> currentTabIndex = ValueNotifier(0);
  static String currentUserEmail = 'alex.traveler@example.com'; // Default for demo

  static void toggleTheme() {
    themeMode.value = themeMode.value == ThemeMode.light 
        ? ThemeMode.dark 
        : ThemeMode.light;
  }

  static void setTabIndex(int index) {
    currentTabIndex.value = index;
  }
}

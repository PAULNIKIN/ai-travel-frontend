import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/app_state.dart';
import 'presentation/screens/splash/splash_screen.dart';

void main() {
  runApp(const AiTravelApp());
}

class AiTravelApp extends StatelessWidget {
  const AiTravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppState.themeMode,
      builder: (context, themeMode, child) {
        return MaterialApp(
          title: 'AI Travel Partner',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}

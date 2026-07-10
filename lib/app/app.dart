import 'package:flutter/material.dart';

import '../features/splash/splash_screen.dart';
import '../theme/app_theme.dart';

class EngineeringOSApp extends StatelessWidget {
  const EngineeringOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EngineeringOS',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}
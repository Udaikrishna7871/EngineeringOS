import 'package:flutter/material.dart';

import 'screens/ai_home_screen.dart';

class AIAssistantScreen extends StatelessWidget {
  const AIAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF070B14),
      body: SafeArea(
        child: AIHomeScreen(),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../models/quick_action.dart';
import '../widgets/ai_header.dart';
import '../widgets/prompt_bar.dart';
import '../widgets/quick_actions_grid.dart';
import '../widgets/recent_chat_list.dart';
import '../widgets/suggestion_chips.dart';
import 'ai_chat_screen.dart';

class AIHomeScreen extends StatefulWidget {
  const AIHomeScreen({super.key});

  @override
  State<AIHomeScreen> createState() => _AIHomeScreenState();
}

class _AIHomeScreenState extends State<AIHomeScreen> {
  final TextEditingController _controller = TextEditingController();

  static const List<QuickAction> quickActions = [
    QuickAction(
      icon: Icons.memory_rounded,
      title: 'Circuit Design',
      subtitle: 'Design, analyze and optimize circuits',
      color: Color(0xFF00D4FF),
    ),
    QuickAction(
      icon: Icons.code_rounded,
      title: 'Generate Code',
      subtitle: 'Arduino, ESP32, Python and more',
      color: Color(0xFF8B5CF6),
    ),
    QuickAction(
      icon: Icons.menu_book_rounded,
      title: 'Explain Concepts',
      subtitle: 'Simple explanations for complex topics',
      color: Color(0xFF22C55E),
    ),
    QuickAction(
      icon: Icons.rocket_launch_rounded,
      title: 'Project Ideas',
      subtitle: 'Unique ideas and project guidance',
      color: Color(0xFFFF8A3D),
    ),
  ];

  static const List<String> recentChats = [
    'Buck Converter Design',
    'ESP32 Smart Irrigation System',
    'MOSFET Basics',
    'How does a Transformer work?',
  ];

  void _openChat() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AIChatScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(34, 26, 34, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AIHeader(
            onBack: () => Navigator.pop(context),
            onHelp: () {},
            onHistory: () {},
            onSettings: () {},
          ),

          const SizedBox(height: 36),

          const Text(
            "Good Morning, Udai 👋",
            style: TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "What would you like to build today?",
            style: TextStyle(
              color: Colors.white60,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 28),

          PromptBar(
            controller: _controller,
            onSend: _openChat,
            onAttach: () {},
            onMic: () {},
          ),

          const SizedBox(height: 18),

          SuggestionChips(
            onSelected: (_) => _openChat(),
          ),

          const SizedBox(height: 32),

          const Text(
            "Quick Actions",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          QuickActionsGrid(
            actions: quickActions,
            onTap: (_) => _openChat(),
          ),

          const SizedBox(height: 32),

          RecentChatList(
            chats: recentChats,
            onTap: (_) => _openChat(),
          ),
        ],
      ),
    );
  }
}
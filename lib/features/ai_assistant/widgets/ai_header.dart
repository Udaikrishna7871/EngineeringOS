import 'package:flutter/material.dart';

class AIHeader extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onHelp;
  final VoidCallback onHistory;
  final VoidCallback onSettings;

  const AIHeader({
    super.key,
    required this.onBack,
    required this.onHelp,
    required this.onHistory,
    required this.onSettings,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onBack,
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'AI Engineer',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        _HeaderButton(
          icon: Icons.help_outline_rounded,
          onTap: onHelp,
        ),
        const SizedBox(width: 10),
        _HeaderButton(
          icon: Icons.history_rounded,
          onTap: onHistory,
        ),
        const SizedBox(width: 10),
        _HeaderButton(
          icon: Icons.settings_rounded,
          onTap: onSettings,
        ),
      ],
    );
  }
}

class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      style: IconButton.styleFrom(
        backgroundColor: const Color(0xFF101A2A),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(
            color: Color(0xFF253A52),
          ),
        ),
      ),
      icon: Icon(icon),
    );
  }
}
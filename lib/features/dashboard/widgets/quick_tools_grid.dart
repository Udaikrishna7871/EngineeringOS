import 'package:flutter/material.dart';

class QuickToolsGrid extends StatelessWidget {
  const QuickToolsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = [
      (
        Icons.calculate_rounded,
        "Calculators",
        const Color(0xFF00D4FF),
      ),
      (
        Icons.menu_book_rounded,
        "Formula Book",
        const Color(0xFFFFB020),
      ),
      (
        Icons.memory_rounded,
        "Components",
        const Color(0xFF7C4DFF),
      ),
      (
        Icons.monitor_heart_rounded,
        "Simulation",
        const Color(0xFF22C55E),
      ),
      (
        Icons.folder_rounded,
        "Projects",
        const Color(0xFFFF6B6B),
      ),
      (
        Icons.edit_note_rounded,
        "Notes",
        const Color(0xFF3B82F6),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: tools.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final tool = tools[index];

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF121B2B),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white10,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: tool.$3.withOpacity(.15),
                child: Icon(
                  tool.$1,
                  color: tool.$3,
                  size: 26,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                tool.$2,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
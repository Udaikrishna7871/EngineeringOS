import 'package:flutter/material.dart';

class RecentActivityCard extends StatelessWidget {
  const RecentActivityCard({super.key});

  @override
  Widget build(BuildContext context) {
    final activities = [
      (
        Icons.calculate_rounded,
        "Solved Ohm's Law",
        "10 mins ago",
        const Color(0xFF00D4FF),
      ),
      (
        Icons.smart_toy_rounded,
        "AI explained MOSFET",
        "25 mins ago",
        const Color(0xFF7C4DFF),
      ),
      (
        Icons.folder_rounded,
        "Edited Smart Helmet",
        "1 hour ago",
        const Color(0xFFFFB020),
      ),
      (
        Icons.menu_book_rounded,
        "Saved Laplace Formula",
        "Yesterday",
        const Color(0xFF22C55E),
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF121B2B),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Recent Activity",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          ...activities.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: item.$4.withOpacity(.15),
                    child: Icon(
                      item.$1,
                      color: item.$4,
                      size: 20,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.$2,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          item.$3,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
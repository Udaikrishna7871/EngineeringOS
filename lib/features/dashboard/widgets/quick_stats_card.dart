import 'package:flutter/material.dart';

class QuickStatsCard extends StatelessWidget {
  const QuickStatsCard({super.key});

  static const _stats = [
    _StatItem(
      icon: Icons.folder_open_rounded,
      value: '12',
      label: 'Projects',
      color: Color(0xFF00D4FF),
    ),
    _StatItem(
      icon: Icons.calculate_rounded,
      value: '248',
      label: 'Calculations',
      color: Color(0xFF7C4DFF),
    ),
    _StatItem(
      icon: Icons.smart_toy_rounded,
      value: '86',
      label: 'AI Chats',
      color: Color(0xFF22C55E),
    ),
    _StatItem(
      icon: Icons.edit_note_rounded,
      value: '36',
      label: 'Notes',
      color: Color(0xFFFFB020),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF111D30),
            Color(0xFF0B1524),
          ],
        ),
        border: Border.all(
          color: const Color(0xFF1E3C5B),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Stats',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 18),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _stats.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 118,
            ),
            itemBuilder: (context, index) {
              final item = _stats[index];

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1422),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: item.color.withValues(alpha: 0.20),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: item.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.color,
                        size: 18,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StatItem {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });
}
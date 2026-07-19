import 'package:flutter/material.dart';

class RecentActivityCard extends StatelessWidget {
  const RecentActivityCard({super.key});

  static const _activities = [
    _Activity(
      icon: Icons.chat_bubble_rounded,
      title: "Buck Converter Design",
      category: "AI Chat",
      time: "10 mins ago",
      color: Color(0xFF00D4FF),
    ),
    _Activity(
      icon: Icons.calculate_rounded,
      title: "Ohm's Law Calculator",
      category: "Calculator",
      time: "25 mins ago",
      color: Color(0xFF22C55E),
    ),
    _Activity(
      icon: Icons.graphic_eq_rounded,
      title: "Low Pass Filter Design",
      category: "Simulation",
      time: "1 hr ago",
      color: Color(0xFF8B5CF6),
    ),
    _Activity(
      icon: Icons.menu_book_rounded,
      title: "Voltage Divider Formula",
      category: "Formula Book",
      time: "2 hrs ago",
      color: Color(0xFFFFB020),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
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
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recent Activity',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: Color(0xFF00D4FF),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._activities.map(
            (activity) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _ActivityTile(activity: activity),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityTile extends StatefulWidget {
  final _Activity activity;

  const _ActivityTile({
    required this.activity,
  });

  @override
  State<_ActivityTile> createState() => _ActivityTileState();
}

class _ActivityTileState extends State<_ActivityTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final activity = widget.activity;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: _hovered
              ? const Color(0xFF132238)
              : const Color(0xFF0A1422),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _hovered
                ? activity.color.withValues(alpha: 0.35)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: activity.color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                activity.icon,
                color: activity.color,
                size: 21,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${activity.category} • ${activity.time}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right_rounded,
              color: _hovered
                  ? activity.color
                  : Colors.white24,
            ),
          ],
        ),
      ),
    );
  }
}

class _Activity {
  final IconData icon;
  final String title;
  final String category;
  final String time;
  final Color color;

  const _Activity({
    required this.icon,
    required this.title,
    required this.category,
    required this.time,
    required this.color,
  });
}
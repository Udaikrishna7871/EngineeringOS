import 'package:flutter/material.dart';

class PinnedProjectsCard extends StatelessWidget {
  const PinnedProjectsCard({super.key});

  static const _projects = [
    _PinnedProject(
      title: 'Smart Irrigation System',
      subtitle: 'IoT Project',
      progress: 0.72,
      color: Color(0xFF00D4FF),
      icon: Icons.water_drop_rounded,
    ),
    _PinnedProject(
      title: 'Battery Management',
      subtitle: 'Embedded System',
      progress: 0.48,
      color: Color(0xFF22C55E),
      icon: Icons.battery_charging_full_rounded,
    ),
    _PinnedProject(
      title: 'Automatic Street Light',
      subtitle: 'Automation',
      progress: 0.31,
      color: Color(0xFFFFB020),
      icon: Icons.lightbulb_rounded,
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
                  'Pinned Projects',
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
          ..._projects.map(
            (project) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _PinnedProjectTile(project: project),
            ),
          ),
        ],
      ),
    );
  }
}

class _PinnedProjectTile extends StatefulWidget {
  final _PinnedProject project;

  const _PinnedProjectTile({
    required this.project,
  });

  @override
  State<_PinnedProjectTile> createState() => _PinnedProjectTileState();
}

class _PinnedProjectTileState extends State<_PinnedProjectTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final percent = (project.progress * 100).round();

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
                ? project.color.withValues(alpha: 0.35)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: project.color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                project.icon,
                color: project.color,
                size: 22,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    project.subtitle,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: project.progress,
                      minHeight: 6,
                      backgroundColor: const Color(0xFF223349),
                      valueColor: AlwaysStoppedAnimation(
                        project.color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '$percent%',
              style: TextStyle(
                color: project.color,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PinnedProject {
  final String title;
  final String subtitle;
  final double progress;
  final Color color;
  final IconData icon;

  const _PinnedProject({
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.color,
    required this.icon,
  });
}
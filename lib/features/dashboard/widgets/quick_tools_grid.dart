import 'package:flutter/material.dart';

class QuickToolsGrid extends StatelessWidget {
  const QuickToolsGrid({super.key});

  static const _tools = [
    _ToolItem(
      icon: Icons.smart_toy_rounded,
      title: 'AI Engineer',
      subtitle: 'Design & solve',
      color: Color(0xFF00D4FF),
    ),
    _ToolItem(
      icon: Icons.calculate_rounded,
      title: 'Calculators',
      subtitle: '250+ tools',
      color: Color(0xFF3B82F6),
    ),
    _ToolItem(
      icon: Icons.menu_book_rounded,
      title: 'Formula Book',
      subtitle: 'All formulas',
      color: Color(0xFFFFB020),
    ),
    _ToolItem(
      icon: Icons.monitor_heart_rounded,
      title: 'Simulation Lab',
      subtitle: 'Circuit & signal',
      color: Color(0xFF8B5CF6),
    ),
    _ToolItem(
      icon: Icons.memory_rounded,
      title: 'Components',
      subtitle: '1000+ parts',
      color: Color(0xFF22C55E),
    ),
    _ToolItem(
      icon: Icons.lightbulb_rounded,
      title: 'Project Hub',
      subtitle: 'Ideas to prototype',
      color: Color(0xFFFFC928),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    final crossAxisCount = width >= 1300
        ? 3
        : width >= 750
            ? 2
            : 1;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _tools.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        mainAxisExtent: 170,
      ),
      itemBuilder: (context, index) {
        return _QuickToolCard(
          tool: _tools[index],
          onTap: () {},
        );
      },
    );
  }
}

class _QuickToolCard extends StatefulWidget {
  final _ToolItem tool;
  final VoidCallback onTap;

  const _QuickToolCard({
    required this.tool,
    required this.onTap,
  });

  @override
  State<_QuickToolCard> createState() => _QuickToolCardState();
}

class _QuickToolCardState extends State<_QuickToolCard> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tool = widget.tool;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 160),
          scale: _pressed
              ? 0.98
              : _hovered
                  ? 1.02
                  : 1,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  tool.color.withValues(
                    alpha: _hovered ? 0.17 : 0.10,
                  ),
                  const Color(0xFF101A2A),
                  const Color(0xFF0A1320),
                ],
              ),
              border: Border.all(
                color: tool.color.withValues(
                  alpha: _hovered ? 0.55 : 0.28,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: tool.color.withValues(
                    alpha: _hovered ? 0.18 : 0.06,
                  ),
                  blurRadius: _hovered ? 28 : 18,
                  spreadRadius: _hovered ? 1 : 0,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: tool.color.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: tool.color.withValues(alpha: 0.35),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: tool.color.withValues(
                              alpha: _hovered ? 0.30 : 0.12,
                            ),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                      child: Icon(
                        tool.icon,
                        color: tool.color,
                        size: 25,
                      ),
                    ),
                    const Spacer(),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: _hovered
                            ? tool.color.withValues(alpha: 0.18)
                            : Colors.white.withValues(alpha: 0.05),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: _hovered
                            ? tool.color
                            : Colors.white38,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  tool.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  tool.subtitle,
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
        ),
      ),
    );
  }
}

class _ToolItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _ToolItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });
}
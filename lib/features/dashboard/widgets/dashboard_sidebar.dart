import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class DashboardSidebar extends StatelessWidget {
  const DashboardSidebar({super.key});

  static const _items = <_SidebarItem>[
    _SidebarItem(LucideIcons.house, 'Workspace'),
    _SidebarItem(LucideIcons.bot, 'AI Engineer'),
    _SidebarItem(Icons.calculate_rounded, 'Calculators'),
    _SidebarItem(Icons.menu_book_rounded, 'Formula Book'),
    _SidebarItem(Icons.monitor_heart_rounded, 'Simulation Lab'),
    _SidebarItem(Icons.memory_rounded, 'Components'),
    _SidebarItem(Icons.folder_rounded, 'Projects'),
    _SidebarItem(Icons.edit_note_rounded, 'Notes'),
    _SidebarItem(Icons.school_rounded, 'Learning Hub'),
    _SidebarItem(Icons.sync_alt_rounded, 'Unit Converter'),
    _SidebarItem(Icons.more_horiz_rounded, 'More'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: const BoxDecoration(
        color: Color(0xFF080D18),
        border: Border(
          right: BorderSide(
            color: Color(0xFF16324A),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 22, 16, 24),
              child: Row(
                children: [
                  _LogoMark(),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Engineering',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: 'OS',
                            style: TextStyle(
                              color: Color(0xFF00D4FF),
                            ),
                          ),
                        ],
                      ),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 6),
                itemBuilder: (context, index) {
                  return _SidebarButton(
                    item: _items[index],
                    selected: index == 0,
                    onTap: () {},
                  );
                },
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(14),
              child: _UpgradeCard(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarButton extends StatefulWidget {
  final _SidebarItem item;
  final bool selected;
  final VoidCallback onTap;

  const _SidebarButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_SidebarButton> createState() => _SidebarButtonState();
}

class _SidebarButtonState extends State<_SidebarButton> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.selected || hovered;

    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color:
              active ? const Color(0xFF062B47) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: widget.selected
                ? const Color(0xFF00D4FF)
                : Colors.transparent,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Icon(
                    widget.item.icon,
                    size: 21,
                    color: active
                        ? const Color(0xFF00D4FF)
                        : Colors.white70,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      widget.item.label,
                      style: TextStyle(
                        color:
                            active ? Colors.white : Colors.white70,
                        fontSize: 14,
                        fontWeight: widget.selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF00D4FF),
            Color(0xFF2563EB),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D4FF).withValues(alpha: 0.28),
            blurRadius: 18,
          ),
        ],
      ),
      child: const Icon(
        Icons.hub_rounded,
        color: Colors.white,
        size: 22,
      ),
    );
  }
}

class _UpgradeCard extends StatelessWidget {
  const _UpgradeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF111C31),
            Color(0xFF17143A),
          ],
        ),
        border: Border.all(
          color: const Color(0xFF7C4DFF).withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                color: Color(0xFFB388FF),
                size: 18,
              ),
              SizedBox(width: 8),
              Text(
                'Upgrade to Pro',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Advanced simulations\nand unlimited AI tools.',
            style: TextStyle(
              color: Colors.white60,
              fontSize: 12,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF6D35E8),
                foregroundColor: Colors.white,
              ),
              child: const Text("Upgrade"),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem {
  final IconData icon;
  final String label;

  const _SidebarItem(this.icon, this.label);
}
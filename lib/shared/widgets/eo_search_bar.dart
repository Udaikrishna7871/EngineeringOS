import 'package:flutter/material.dart';

class EOSearchBar extends StatelessWidget {
  final VoidCallback? onTap;

  const EOSearchBar({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: const Color(0xFF182436),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFF00D4FF).withValues(alpha: 0.15),
          ),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.search,
              color: Colors.white70,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                "Search calculators, AI, formulas...",
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 15,
                ),
              ),
            ),
            Icon(
              Icons.auto_awesome,
              color: Color(0xFF00D4FF),
            ),
          ],
        ),
      ),
    );
  }
}
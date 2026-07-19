import 'package:flutter/material.dart';

class EOCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const EOCard({
    super.key,
    required this.child,
    this.onTap,
  });

  @override
  State<EOCard> createState() => _EOCardState();
}

class _EOCardState extends State<EOCard> {
  double scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => scale = 1.03),
      onExit: (_) => setState(() => scale = 1.0),
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => scale = 0.98),
        onTapUp: (_) => setState(() => scale = 1.03),
        onTapCancel: () => setState(() => scale = 1.0),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 200),
          scale: scale,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF182436),
                  Color(0xFF101826),
                ],
              ),
              border: Border.all(
                color: const Color(0xFF00D4FF).withValues(alpha: 0.15),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00D4FF).withValues(alpha: 0.08),
                  blurRadius: 20,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
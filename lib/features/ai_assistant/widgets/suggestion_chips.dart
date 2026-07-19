import 'package:flutter/material.dart';

class SuggestionChips extends StatelessWidget {
  final ValueChanged<String>? onSelected;

  const SuggestionChips({
    super.key,
    this.onSelected,
  });

  static const _suggestions = [
    'Design a Buck Converter',
    'Explain MOSFET',
    'Generate Arduino Code',
    'Solve this Circuit',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: _suggestions.map((suggestion) {
        return InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () => onSelected?.call(suggestion),
          child: Ink(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF101A2A),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: const Color(0xFF29405A),
              ),
            ),
            child: Text(
              suggestion,
              style: const TextStyle(
                color: Color(0xFF8EC9FF),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
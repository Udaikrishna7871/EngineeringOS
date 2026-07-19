import 'package:flutter/material.dart';

class PromptBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onSend;
  final VoidCallback? onAttach;
  final VoidCallback? onMic;

  const PromptBar({
    super.key,
    required this.controller,
    this.onSend,
    this.onAttach,
    this.onMic,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF101A2A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF275580),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              style: const TextStyle(
                color: Colors.white,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Ask EngiMind...",
                hintStyle: TextStyle(
                  color: Colors.white54,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: onAttach,
            icon: const Icon(
              Icons.attach_file_rounded,
              color: Colors.white60,
            ),
          ),
          IconButton(
            onPressed: onMic,
            icon: const Icon(
              Icons.mic_none_rounded,
              color: Colors.white60,
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onSend,
            borderRadius: BorderRadius.circular(50),
            child: Ink(
              width: 46,
              height: 46,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF00D4FF),
                    Color(0xFF6D35E8),
                  ],
                ),
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
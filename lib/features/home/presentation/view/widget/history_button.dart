import 'package:flutter/material.dart';

class HistoryButton extends StatelessWidget {
  final bool isDark;
  final VoidCallback onPressed;

  const HistoryButton({super.key, required this.isDark, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.history, color: isDark ? Colors.white : Colors.black),
      onPressed: onPressed,
    );
  }
}

import 'package:flutter/material.dart';

class CalculatorDisplay extends StatelessWidget {
  final String display;
  final bool isDark;

  const CalculatorDisplay({super.key, required this.display, required this.isDark});

  @override
  Widget build(BuildContext context) {
    Color textColor = isDark ? Colors.white : Colors.black;

    return Expanded(
      child: Container(
        alignment: Alignment.bottomRight,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: SingleChildScrollView(
          reverse: true,
          scrollDirection: Axis.horizontal,
          child: Text(
            display,
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}

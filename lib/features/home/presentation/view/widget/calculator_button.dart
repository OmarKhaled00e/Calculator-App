import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final bool isOperator;
  final bool isZero;
  final bool isDark;
  final VoidCallback onTap;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.isOperator,
    this.isZero = false,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color buttonColor = isOperator
        ? (isDark ? const Color(0xFFFF9500) : const Color(0xFF0066FF))
        : (isDark ? const Color(0xFF2C2C2C) : const Color(0xFFE0E0E0));
    Color textColor = isDark ? Colors.white : Colors.black;

    return Expanded(
      flex: isZero ? 2 : 1,
      child: Padding(
        padding: EdgeInsets.all(4.0),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: buttonColor,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: 28,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

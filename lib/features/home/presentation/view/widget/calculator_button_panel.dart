import 'package:flutter/material.dart';
import 'calculator_button.dart';

class CalculatorButtonPanel extends StatelessWidget {
  final bool isDark;
  final Function(String) onOperation;

  const CalculatorButtonPanel({super.key, required this.isDark, required this.onOperation});

  @override
  Widget build(BuildContext context) {
    List<List<String>> buttons = [
      ['C', '+/-', '%', '÷'],
      ['7', '8', '9', '×'],
      ['4', '5', '6', '-'],
      ['1', '2', '3', '+'],
      ['0', '.', '='],
    ];

    List<List<bool>> isOperator = [
      [false, false, false, true],
      [false, false, false, true],
      [false, false, false, true],
      [false, false, false, true],
      [false, false, true],
    ];

    return Container(
      padding: EdgeInsets.all(12),
      child: Column(
        children: List.generate(buttons.length, (i) {
          return Row(
            children: List.generate(buttons[i].length, (j) {
              return CalculatorButton(
                text: buttons[i][j],
                isOperator: isOperator[i][j],
                isZero: i == 4 && j == 0,
                isDark: isDark,
                onTap: () => onOperation(buttons[i][j]),
              );
            }),
          );
        }),
      ),
    );
  }
}

import 'package:calc/features/home/presentation/manager/calculator/claculator_cubit.dart';
import 'package:calc/features/home/presentation/manager/calculator/claulator_state.dart';
import 'package:calc/features/home/presentation/view/widget/calcuator_display.dart';
import 'package:calc/features/home/presentation/view/widget/calculator_button_panel.dart';
import 'package:calc/features/home/presentation/view/widget/history_button.dart';
import 'package:calc/features/home/presentation/view/widget/history_dialog.dart';
import 'package:calc/features/home/presentation/view/widget/theme_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalculatorCubit, CalculatorState>(
      builder: (context, state) {
        final cubit = context.read<CalculatorCubit>();
        Color backgroundColor = state.isDark ?Color(0xFF121212) :Color(0xFFF5F5F5);

        return Scaffold(
          backgroundColor: backgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            actions: [
              ThemeToggleButton(isDark: state.isDark, onToggle: cubit.toggleTheme),
              HistoryButton(isDark: state.isDark, onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => HistoryDialog(cubit: cubit, state: state),
                );
              }),
            ],
          ),
          body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CalculatorDisplay(display: state.display, isDark: state.isDark),
                CalculatorButtonPanel(isDark: state.isDark, onOperation: cubit.pressButton),
              ],
            ),
          ),
        );
      },
    );
  }
}

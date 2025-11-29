import 'package:bloc/bloc.dart';
import 'package:calc/features/home/domain/use_case/calculate_use_case.dart';
import 'package:calc/features/home/domain/use_case/history_use_case.dart';
import 'package:calc/features/home/domain/use_case/theme_use_case.dart';
import 'package:calc/features/home/presentation/manager/calculator/claulator_state.dart';

class CalculatorCubit extends Cubit<CalculatorState> {
  final CalculateUseCase calculateUseCase;
  final HistoryUseCase historyUseCase;
  final ThemeUseCase themeUseCase;

  CalculatorCubit({required this.calculateUseCase, required this.historyUseCase, required this.themeUseCase})
      : super(CalculatorState(display: '0', history: [], isDark: true)) {
    _loadTheme();
    _loadHistory();
  }

  double? firstOperand;
  String? operator;
  bool shouldResetDisplay = false;

  void _loadTheme() async {
    bool theme = await themeUseCase.loadTheme();
    emit(state.copyWith(isDark: theme));
  }

  void toggleTheme() async {
    bool newTheme = !state.isDark;
    await themeUseCase.saveTheme(newTheme);
    emit(state.copyWith(isDark: newTheme));
  }

  void _loadHistory() async {
    List<String> hist = await historyUseCase.loadHistory();
    emit(state.copyWith(history: hist));
  }

  void pressButton(String value) async {
    String display = state.display;

    if (value == 'C') {
      display = '0';
      firstOperand = null;
      operator = null;
      shouldResetDisplay = false;
    } else if (value == '+/-') {
      if (display.startsWith('-')) display = display.substring(1);
      else if (display != '0') display = '-$display';
    } else if (value == '%') {
      double current = double.tryParse(display) ?? 0;
      display = (current / 100).toString();
    } else if (['+', '-', '×', '÷'].contains(value)) {
      if (operator != null && firstOperand != null && !shouldResetDisplay) await _calculate();
      else firstOperand = double.tryParse(display);
      operator = value;
      shouldResetDisplay = true;
      emit(state.copyWith(display: display));
      return;
    } else if (value == '=') {
      await _calculate();
      operator = null;
      firstOperand = null;
      shouldResetDisplay = true;
      return;
    } else {
      if (display == '0' || shouldResetDisplay) {
        display = value;
        shouldResetDisplay = false;
      } else display += value;
    }

    emit(state.copyWith(display: display));
  }

  Future<void> _calculate() async {
    double secondOperand = double.tryParse(state.display) ?? 0;
    double? result = calculateUseCase.execute(firstOperand ?? 0, secondOperand, operator ?? '');

    if (result != null) {
      String newDisplay = result % 1 == 0 ? result.toInt().toString() : result.toStringAsFixed(2);
      List<String> newHistory = List.from(state.history)
        ..add('${firstOperand?.toString()} $operator $secondOperand = $newDisplay');
      await historyUseCase.saveHistory(newHistory);
      firstOperand = result;
      emit(state.copyWith(display: newDisplay, history: newHistory));
    }
  }

  Future<void> deleteHistoryItem(int index) async {
    List<String> newHistory = List.from(state.history)..removeAt(index);
    await historyUseCase.saveHistory(newHistory);
    emit(state.copyWith(history: newHistory));
  }

  Future<void> clearHistory() async {
    await historyUseCase.clearHistory();
    emit(state.copyWith(history: []));
  }
}
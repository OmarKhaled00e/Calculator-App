class CalculatorState {
  final String display;
  final List<String> history;
  final bool isDark;

  CalculatorState({required this.display, required this.history, required this.isDark});

  CalculatorState copyWith({String? display, List<String>? history, bool? isDark}) {
    return CalculatorState(
      display: display ?? this.display,
      history: history ?? this.history,
      isDark: isDark ?? this.isDark,
    );
  }
}
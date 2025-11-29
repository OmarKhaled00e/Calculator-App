import 'package:calc/features/home/data/calculator_repository.dart';

class ThemeUseCase {
  final CalculatorRepository repository;
  ThemeUseCase(this.repository);

  Future<bool> loadTheme() => repository.loadTheme();
  Future<void> saveTheme(bool isDark) => repository.saveTheme(isDark);
}
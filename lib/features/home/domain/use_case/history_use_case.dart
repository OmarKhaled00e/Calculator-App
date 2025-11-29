import 'package:calc/features/home/data/calculator_repository.dart';

class HistoryUseCase {
  final CalculatorRepository repository;
  HistoryUseCase(this.repository);

  Future<List<String>> loadHistory() => repository.loadHistory();
  Future<void> saveHistory(List<String> history) => repository.saveHistory(history);
  Future<void> clearHistory() => repository.clearHistory();
}

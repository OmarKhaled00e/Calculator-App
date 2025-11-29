import 'package:calc/features/home/data/calculator_repository.dart';
import 'package:calc/features/home/domain/use_case/calculate_use_case.dart';
import 'package:calc/features/home/domain/use_case/history_use_case.dart';
import 'package:calc/features/home/domain/use_case/theme_use_case.dart';
import 'package:calc/features/home/presentation/manager/calculator/claculator_cubit.dart';
import 'package:calc/features/home/presentation/manager/calculator/claulator_state.dart';
import 'package:calc/features/home/presentation/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  final repository = CalculatorRepository();
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final CalculatorRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CalculatorCubit(
            calculateUseCase: CalculateUseCase(),
            historyUseCase: HistoryUseCase(repository),
            themeUseCase: ThemeUseCase(repository),
          ),
        ),
      ],
      child: BlocBuilder<CalculatorCubit, CalculatorState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              brightness: state.isDark ? Brightness.dark : Brightness.light,
            ),
            home: CalculatorScreen(),
          );
        },
      ),
    );
  }
}

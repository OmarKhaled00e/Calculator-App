import 'package:calc/features/home/presentation/manager/calculator/claculator_cubit.dart';
import 'package:calc/features/home/presentation/manager/calculator/claulator_state.dart';
import 'package:flutter/material.dart';

class HistoryDialog extends StatelessWidget {
  final CalculatorCubit cubit;
  final CalculatorState state;

  const HistoryDialog({super.key, required this.cubit, required this.state});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: state.isDark ? Colors.grey[900] : Colors.white,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('History', style: TextStyle(color: state.isDark ? Colors.white : Colors.black)),
          IconButton(
            icon: Icon(Icons.delete_sweep, color: state.isDark ? Colors.orange : Colors.blue),
            onPressed: () async {
              await cubit.clearHistory();
            },
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: state.history.isEmpty
            ? Text('No history', style: TextStyle(color: state.isDark ? Colors.white : Colors.black))
            : ListView.builder(
                shrinkWrap: true,
                itemCount: state.history.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(state.history[index], style: TextStyle(color: state.isDark ? Colors.white : Colors.black)),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: state.isDark ? Colors.orange : Colors.blue),
                      onPressed: () async {
                        await cubit.deleteHistoryItem(index);
                      },
                    ),
                  );
                },
              ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Close', style: TextStyle(color: state.isDark ? Colors.orange : Colors.blue)),
        ),
      ],
    );
  }
}

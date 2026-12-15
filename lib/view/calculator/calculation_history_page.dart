import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/viewmodel/repo/calculation_repository.dart';

@RoutePage()
class CalculationHistoryPage extends StatelessWidget {
  const CalculationHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('История вычислений')),
      body: StreamBuilder<List<CalculationHistoryData>>(
        stream: context.read<CalculationRepository>().watchHistory(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Не удалось загрузить историю: ${snapshot.error}'),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final history = snapshot.data!;
          if (history.isEmpty) {
            return const Center(child: Text('История вычислений пуста'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: history.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = history[index];
              return Card(
                child: ListTile(
                  title: Text(item.expression),
                  subtitle: Text(_formatDate(item.createdAt)),
                  trailing: Text(
                    '= ${item.result}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _formatDate(DateTime dateTime) {
    final date = dateTime.toLocal();
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$day.$month.${date.year} $hour:$minute';
  }
}

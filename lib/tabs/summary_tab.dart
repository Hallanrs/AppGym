import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/training_controller.dart';
import '../models/muscle_group.dart';

class SummaryTab extends StatelessWidget {
  const SummaryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TrainingController>(
      builder: (context, training, _) {
        final data = training.weeklyMinutesByGroup();
        final groups = MuscleGroup.values;
        final values = groups.map((g) => (data[g] ?? 0).toDouble()).toList();
        final total = values.fold<double>(0, (a, b) => a + b);
        final maxY =
        (values.isEmpty ? 0.0 : values.reduce((a, b) => a > b ? a : b));

        if (total <= 0) {
          return const Center(
            child: Text('Nenhum treino nos últimos 7 dias'),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Tempo por grupo muscular (min) — últimos 7 dias',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: BarChart(
                    BarChartData(
                      maxY: (maxY <= 0 ? 10 : (maxY * 1.2)),
                      barTouchData: BarTouchData(enabled: false),
                      barGroups: [
                        for (var i = 0; i < groups.length; i++)
                          BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: values[i],
                                width: 22,
                                borderRadius: BorderRadius.circular(4),
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ],
                          ),
                      ],
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 60,
                            getTitlesWidget: (value, meta) {
                              final i = value.toInt();
                              if (i < 0 || i >= groups.length) {
                                return const SizedBox.shrink();
                              }
                              final label = muscleLabel(groups[i]);
                              return Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Transform.rotate(
                                  angle: -0.6,
                                  child: Text(
                                    label,
                                    textAlign: TextAlign.center,
                                    style:
                                    Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 44,
                            getTitlesWidget: (v, _) =>
                                Text(v.toInt().toString()),
                          ),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      gridData: const FlGridData(show: true),
                      borderData: FlBorderData(show: false),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Total: ${total.toStringAsFixed(1)} min',
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }
}

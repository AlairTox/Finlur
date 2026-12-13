import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'providers/portfolio_providers.dart';

class CombinedHistoryChartPage extends ConsumerWidget {
  const CombinedHistoryChartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(portfolioHistoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Histórico combinado')),
      body: historyAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (history) {
          if (history.length < 2) {
            return const Center(
              child: Text('Se necesitan al menos dos registros diarios'),
            );
          }

          final equitySpots = <FlSpot>[];
          final fixedSpots = <FlSpot>[];
          final totalSpots = <FlSpot>[];

          for (var i = 0; i < history.length; i++) {
            final snapshot = history[i];
            equitySpots.add(FlSpot(i.toDouble(), snapshot.equityValue));
            fixedSpots.add(FlSpot(i.toDouble(), snapshot.fixedIncomeValue));
            totalSpots.add(FlSpot(i.toDouble(), snapshot.totalValue));
          }

          final allValues = [
            for (final snapshot in history) snapshot.equityValue,
            for (final snapshot in history) snapshot.fixedIncomeValue,
            for (final snapshot in history) snapshot.totalValue,
          ];
          final minValue = allValues.reduce((a, b) => a < b ? a : b);
          final maxValue = allValues.reduce((a, b) => a > b ? a : b);
          final padding = (maxValue - minValue).abs() * 0.1;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _Legend(color: Colors.blue, text: 'Total'),
                    SizedBox(width: 12),
                    _Legend(color: Colors.green, text: 'Variable'),
                    SizedBox(width: 12),
                    _Legend(color: Colors.orange, text: 'Fija'),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: LineChart(
                      LineChartData(
                        minY: minValue - padding,
                        maxY: maxValue + padding,
                        gridData: const FlGridData(show: true),
                        borderData: FlBorderData(show: false),
                        titlesData: const FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 56,
                              minIncluded: false,
                              maxIncluded: false,
                            ),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        lineTouchData: LineTouchData(
                          handleBuiltInTouches: true,
                          touchTooltipData: LineTouchTooltipData(
                            getTooltipColor: (_) =>
                                Colors.black.withOpacity(0.85),
                            getTooltipItems: (touchedSpots) {
                              return touchedSpots.map((spot) {
                                final dateIndex = spot.x.round();
                                final date =
                                    (dateIndex >= 0 &&
                                        dateIndex < history.length)
                                    ? history[dateIndex].date
                                    : null;
                                final dateLabel = date == null
                                    ? ''
                                    : '${date.day}/${date.month}/${date.year}';
                                return LineTooltipItem(
                                  '${spot.y.toStringAsFixed(2)}\n$dateLabel',
                                  const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                );
                              }).toList();
                            },
                          ),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            spots: totalSpots,
                            isCurved: true,
                            color: Colors.blue,
                            barWidth: 3,
                            dotData: const FlDotData(show: false),
                          ),
                          LineChartBarData(
                            spots: equitySpots,
                            isCurved: true,
                            color: Colors.green,
                            barWidth: 2,
                            dotData: const FlDotData(show: false),
                          ),
                          LineChartBarData(
                            spots: fixedSpots,
                            isCurved: true,
                            color: Colors.orange,
                            barWidth: 2,
                            dotData: const FlDotData(show: false),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.text});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, color: color),
        const SizedBox(width: 4),
        Text(text),
      ],
    );
  }
}

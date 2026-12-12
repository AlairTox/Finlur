import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/market/yahoo_models.dart';
import 'providers/portfolio_providers.dart';

class InstrumentChartPage extends ConsumerStatefulWidget {
  const InstrumentChartPage({
    super.key,
    required this.ticker,
    required this.name,
  });

  final String ticker;
  final String name;

  @override
  ConsumerState<InstrumentChartPage> createState() =>
      _InstrumentChartPageState();
}

class _InstrumentChartPageState extends ConsumerState<InstrumentChartPage> {
  String _range = '1mo';

  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(
      yahooHistoryProvider((ticker: widget.ticker, range: _range)),
    );
    final instrumentAsync = ref.watch(yahooInstrumentProvider(widget.ticker));

    return Scaffold(
      appBar: AppBar(title: Text('${widget.name} · ${widget.ticker}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          instrumentAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (error, _) => Text('Precio no disponible: $error'),
            data: (data) => Text(
              '${data.currentPrice.toStringAsFixed(2)} · '
              '${data.exchangeRateToMxn.toStringAsFixed(4)} MXN',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 16),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: '1mo', label: Text('1M')),
              ButtonSegment(value: '6mo', label: Text('6M')),
              ButtonSegment(value: '1y', label: Text('1A')),
              ButtonSegment(value: '5y', label: Text('5A')),
            ],
            selected: {_range},
            onSelectionChanged: (selection) {
              setState(() => _range = selection.first);
            },
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 300,
            child: historyAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) =>
                  Center(child: Text('No se pudo cargar el histórico: $error')),
              data: (history) {
                if (history.isEmpty) {
                  return const Center(child: Text('Sin datos históricos'));
                }
                return _PriceChart(history: history);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceChart extends StatelessWidget {
  const _PriceChart({required this.history});

  final List<HistoricalPrice> history;

  @override
  Widget build(BuildContext context) {
    final spots = <FlSpot>[];
    for (var i = 0; i < history.length; i++) {
      spots.add(FlSpot(i.toDouble(), history[i].price));
    }

    final prices = history.map((item) => item.price).toList();
    final minPrice = prices.reduce((a, b) => a < b ? a : b);
    final maxPrice = prices.reduce((a, b) => a > b ? a : b);
    final padding = (maxPrice - minPrice).abs() * 0.1;

    return LineChart(
      LineChartData(
        minY: minPrice - padding,
        maxY: maxPrice + padding,
        gridData: const FlGridData(show: true),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              interval: (history.length / 5).ceilToDouble(),
              getTitlesWidget: (value, meta) {
                final index = value.round();
                if (index < 0 || index >= history.length) {
                  return const SizedBox.shrink();
                }
                final date = history[index].date;
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    '${date.day}/${date.month}',
                    style: const TextStyle(fontSize: 10),
                  ),
                );
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: Theme.of(context).colorScheme.primary,
            barWidth: 3,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: Theme.of(context).colorScheme.primary
                  .withValues(alpha: 0.12),
            ),
          ),
        ],
      ),
    );
  }
}

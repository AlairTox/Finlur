import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models/currency.dart';
import '../../domain/models/equity_holding.dart';
import '../../domain/models/equity_operation.dart';
import '../../domain/market/yahoo_models.dart';
import '../add_position/add_position_page.dart';
import '../add_position/add_sale_page.dart';
import 'providers/portfolio_providers.dart';

class InstrumentChartPage extends ConsumerStatefulWidget {
  const InstrumentChartPage({
    super.key,
    required this.ticker,
    required this.name,
    required this.currency,
  });

  final String ticker;
  final String name;
  final Currency currency;

  @override
  ConsumerState<InstrumentChartPage> createState() =>
      _InstrumentChartPageState();
}

class _InstrumentChartPageState extends ConsumerState<InstrumentChartPage> {
  String _range = '1mo';

  String _formatSignedMxn(double value) {
    final sign = value >= 0 ? '+' : '-';
    return '$sign\$ ${value.abs().toStringAsFixed(2)} MXN';
  }

  String _formatMxn(double value) {
    return '\$ ${value.toStringAsFixed(2)} MXN';
  }

  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(
      yahooHistoryProvider((ticker: widget.ticker, range: _range)),
    );
    final instrumentAsync = ref.watch(yahooInstrumentProvider(widget.ticker));
    final holdingsAsync = ref.watch(equityHoldingsProvider);
    final operationsAsync = ref.watch(equityOperationsProvider);

    return Scaffold(
      appBar: AppBar(title: Text('${widget.name} · ${widget.ticker}')),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TabBar(
                tabs: [
                  Tab(text: 'General'),
                  Tab(text: 'Historial'),
                  Tab(text: 'Acerca de'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      holdingsAsync.when(
                        loading: () => const LinearProgressIndicator(),
                        error: (error, _) => Text('Error de posición: $error'),
                        data: (holdings) {
                          EquityHolding? holding;
                          for (final item in holdings) {
                            if (item.position.instrument.ticker.toUpperCase() ==
                                widget.ticker.toUpperCase()) {
                              holding = item;
                              break;
                            }
                          }

                          return instrumentAsync.when(
                            loading: () => const LinearProgressIndicator(),
                            error: (error, _) =>
                                Text('Precio no disponible: $error'),
                            data: (data) {
                              final nativeCurrencyCode =
                                  widget.currency.isoCode;
                              final nativePrice = data.currentPrice
                                  .toStringAsFixed(2);
                              final mxnPrice =
                                  (data.currentPrice * data.exchangeRateToMxn)
                                      .toStringAsFixed(2);
                              final priceLabel = widget.currency == Currency.mxn
                                  ? '\$$nativePrice MXN'
                                  : '\$$nativePrice $nativeCurrencyCode · \$$mxnPrice MXN';

                              final gainMxn = holding?.gainInMxn ?? 0;
                              final gainPct = holding?.returnPercentage ?? 0;
                              final gainColor = gainMxn >= 0
                                  ? Colors.green
                                  : Colors.red;

                              return Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Precio actual',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium,
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  priceLabel,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .headlineSmall,
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                '${gainPct >= 0 ? '+' : ''}${gainPct.toStringAsFixed(2)}%',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: gainColor,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                _formatSignedMxn(gainMxn),
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  color: gainColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        'Cantidad: ${holding?.position.quantity.toStringAsFixed(4) ?? '0.0000'}',
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Costo promedio de compra: '
                                        '${_formatMxn(holding?.position.averagePurchasePrice.toDouble() ?? 0)}',
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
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
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: historyAsync.when(
                            loading: () => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            error: (error, _) => Center(
                              child: Text(
                                'No se pudo cargar el histórico: $error',
                              ),
                            ),
                            data: (history) {
                              if (history.isEmpty) {
                                return const Center(
                                  child: Text('Sin datos históricos'),
                                );
                              }
                              return _PriceChart(history: history);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  AddSalePage(initialTicker: widget.ticker),
                            ),
                          );
                        },
                        icon: const Icon(Icons.sell),
                        label: const Text('Registrar venta'),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => AddPositionPage(
                                initialTicker: widget.ticker,
                                initialName: widget.name,
                                initialCurrency: widget.currency,
                                lockInstrument: true,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.add_shopping_cart),
                        label: const Text('Registrar nueva compra'),
                      ),
                    ],
                  ),
                  operationsAsync.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (error, _) =>
                        Center(child: Text('Error de historial: $error')),
                    data: (operations) {
                      final filtered = operations
                          .where(
                            (operation) =>
                                operation.ticker.toUpperCase() ==
                                widget.ticker.toUpperCase(),
                          )
                          .toList();

                      if (filtered.isEmpty) {
                        return const Center(
                          child: Text('Sin operaciones para este instrumento'),
                        );
                      }

                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final operation = filtered[index];
                          final isPurchase =
                              operation.type == EquityOperationType.purchase;
                          final opLabel = isPurchase ? 'Compra' : 'Venta';
                          final opColor = isPurchase
                              ? Colors.green
                              : Colors.red;
                          final date = operation.date;
                          return ListTile(
                            leading: Icon(
                              isPurchase
                                  ? Icons.arrow_downward
                                  : Icons.arrow_upward,
                              color: opColor,
                            ),
                            title: Text(
                              '$opLabel · ${operation.quantity.toStringAsFixed(4)}',
                            ),
                            subtitle: Text(
                              '${date.day}/${date.month}/${date.year} · '
                              '\$ ${operation.price.toStringAsFixed(2)} ${operation.currencyCode}',
                            ),
                          );
                        },
                      );
                    },
                  ),
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Sección Acerca de en construcción.\n\n'
                        'Aquí mostraremos perfil del instrumento, mercado, '
                        'riesgo y datos clave.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 56,
              minIncluded: false,
              maxIncluded: false,
              interval: (maxPrice - minPrice).abs() <= 0
                  ? 1
                  : (maxPrice - minPrice).abs() / 4,
              getTitlesWidget: (value, meta) {
                final epsilon = (meta.max - meta.min).abs() * 0.02;
                final isEdge =
                    (value - meta.min).abs() <= epsilon ||
                    (value - meta.max).abs() <= epsilon;
                if (isEdge) {
                  return const SizedBox.shrink();
                }

                return Text(
                  value.toStringAsFixed(2),
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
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
        lineTouchData: LineTouchData(
          handleBuiltInTouches: true,
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => Colors.black.withValues(alpha: 0.85),
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                final index = spot.x.round();
                final date = (index >= 0 && index < history.length)
                    ? history[index].date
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

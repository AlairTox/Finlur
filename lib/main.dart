import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'domain/models/currency.dart';
import 'domain/models/fixed_income.dart';
import 'features/add_position/add_position_page.dart';
import 'features/portfolio/operations_history_page.dart';
import 'features/portfolio/providers/portfolio_providers.dart';
import 'features/portfolio/instrument_chart_page.dart';
import 'features/portfolio/combined_history_chart_page.dart';
import 'features/fixed_income/fixed_income_page.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Finlur',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF177B57)),
        useMaterial3: true,
      ),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends ConsumerWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final holdingsAsync = ref.watch(equityHoldingsProvider);
    final summaryAsync = ref.watch(portfolioSummaryProvider);
    final fixedSummaryAsync = ref.watch(fixedIncomeSummaryProvider);
    final fixedPositionsAsync = ref.watch(fixedIncomesProvider);

    ref.watch(portfolioMarketRefreshProvider);
    ref.watch(recordPortfolioSnapshotProvider);

    return DefaultTabController(
      length: 2,
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Mi portafolio'),
              actions: [
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'history') {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => const OperationsHistoryPage(),
                        ),
                      );
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'history', child: Text('Historial')),
                  ],
                ),
              ],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                final tabIndex = DefaultTabController.of(context).index;
                final page = tabIndex == 1
                    ? const AddFixedIncomePage()
                    : const AddPositionPage();

                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (context) => page),
                );
              },
              child: const Icon(Icons.add),
            ),
            body: summaryAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) =>
                  Center(child: Text('No se pudo cargar el portafolio: $error')),
              data: (summary) {
                final fixedSummary = fixedSummaryAsync.value;

                final fixedAccruedValue = fixedSummary?.accruedValue ?? 0;
                final fixedInvestedValue = fixedSummary?.investedAmount ?? 0;
                final totalCurrentValue =
                    summary.currentValueInMxn + fixedAccruedValue;
                final totalInvestedValue =
                    summary.investedValueInMxn + fixedInvestedValue;
                final totalGain = totalCurrentValue - totalInvestedValue;
                final totalReturn = totalInvestedValue == 0
                    ? 0.0
                    : totalGain / totalInvestedValue * 100;
                final isPositive = totalGain >= 0;

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Valor total',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _formatMxn(totalCurrentValue),
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${isPositive ? '+' : ''}${_formatMxn(totalGain)} '
                                '(${totalReturn.toStringAsFixed(2)}%)',
                                style: TextStyle(
                                  color: isPositive ? Colors.green : Colors.red,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Invertido: ${_formatMxn(totalInvestedValue)}',
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Ganancia realizada: '
                                '${_formatMxn(summary.realizedGainInMxn)}',
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Histórico acumulado: '
                                '${_formatMxn(summary.historicalValueInMxn + fixedAccruedValue)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: TabBar(
                        tabs: [
                          Tab(text: 'Renta variable'),
                          Tab(text: 'Renta fija'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: TabBarView(
                        children: [
                          holdingsAsync.when(
                            loading: () =>
                                const Center(child: CircularProgressIndicator()),
                            error: (error, stackTrace) => Center(
                              child: Text(
                                'No se pudieron cargar las posiciones: $error',
                              ),
                            ),
                            data: (holdings) {
                              return ListView(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  0,
                                  16,
                                  16,
                                ),
                                children: [
                                  Text(
                                    'Posiciones',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge,
                                  ),
                                  const SizedBox(height: 8),
                                  for (final holding in holdings)
                                    Card(
                                      child: ListTile(
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute<void>(
                                              builder: (_) =>
                                                  InstrumentChartPage(
                                                    ticker: holding
                                                        .position
                                                        .instrument
                                                        .ticker,
                                                    name: holding
                                                        .position
                                                        .instrument
                                                        .name,
                                                    currency: holding
                                                        .position
                                                        .instrument
                                                        .currency,
                                                  ),
                                            ),
                                          );
                                        },
                                        title: Text(
                                          holding.position.instrument.name,
                                        ),
                                        subtitle: Text(
                                          '${holding.position.instrument.ticker} · '
                                          '${holding.position.quantity.toStringAsFixed(2)} acciones · '
                                          '${holding.position.instrument.currency.isoCode}',
                                        ),
                                        trailing: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              _formatMxn(
                                                holding.currentValueInMxn,
                                              ),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              '${holding.returnPercentage >= 0 ? '+' : ''}'
                                              '${holding.returnPercentage.toStringAsFixed(2)}%',
                                              style: TextStyle(
                                                color:
                                                    holding.returnPercentage >=
                                                        0
                                                    ? Colors.green
                                                    : Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 12),
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const CombinedHistoryChartPage(),
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.show_chart),
                                    label: const Text('Ver histórico combinado'),
                                  ),
                                ],
                              );
                            },
                          ),
                          fixedPositionsAsync.when(
                            loading: () =>
                                const Center(child: CircularProgressIndicator()),
                            error: (error, _) => Center(
                              child: Text('Error al cargar renta fija: $error'),
                            ),
                            data: (positions) {
                              if (positions.isEmpty) {
                                return ListView(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    0,
                                    16,
                                    16,
                                  ),
                                  children: const [
                                    Card(
                                      child: ListTile(
                                        title: Text(
                                          'Sin instrumentos de renta fija',
                                        ),
                                        subtitle: Text(
                                          'Usa el botón + para agregar CETES, BONDDIA, UDIBONOS u otros bonos.',
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }

                              return ListView(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  0,
                                  16,
                                  16,
                                ),
                                children: [
                                  Text(
                                    'Instrumentos de renta fija',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge,
                                  ),
                                  const SizedBox(height: 8),
                                  for (final position in positions)
                                    Card(
                                      child: ListTile(
                                        title: Text(
                                          '${position.type.label} · ${position.name}',
                                        ),
                                        subtitle: Text(
                                          '${position.annualRatePercent.toStringAsFixed(2)}% anual · '
                                          '${position.frequency.label}',
                                        ),
                                        trailing: Text(
                                          _formatMxn(position.accruedValue),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 12),
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const FixedIncomePage(),
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.account_balance),
                                    label: const Text(
                                      'Abrir detalle de renta fija',
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}

String _formatMxn(double value) {
  final prefix = value < 0 ? r'-$ ' : r'$ ';
  final absoluteValue = value.abs().toStringAsFixed(2);
  return '$prefix$absoluteValue MXN';
}

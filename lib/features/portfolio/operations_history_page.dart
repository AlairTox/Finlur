import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models/currency.dart';
import '../../domain/models/equity_instrument.dart';
import '../../domain/models/equity_operation.dart';
import '../../domain/models/equity_position.dart';
import '../../domain/models/equity_sale.dart';
import 'providers/portfolio_providers.dart';

class OperationsHistoryPage extends ConsumerWidget {
  const OperationsHistoryPage({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    EquityOperation operation,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          operation.type == EquityOperationType.purchase
              ? 'Eliminar compra'
              : 'Eliminar venta',
        ),
        content: const Text(
          'Esta operación se recalculará en todo el portafolio.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final repository = ref.read(equityPositionRepositoryProvider);
    if (operation.type == EquityOperationType.purchase) {
      await repository.deletePosition(operation.id);
    } else {
      await repository.deleteSale(operation.id);
    }
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    EquityOperation operation,
  ) async {
    final quantityController = TextEditingController(
      text: operation.quantity.toStringAsFixed(6),
    );
    final priceController = TextEditingController(
      text: operation.price.toStringAsFixed(6),
    );
    final exchangeController = TextEditingController(
      text: operation.exchangeRateToMxn.toStringAsFixed(6),
    );
    var date = operation.date;

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(
            operation.type == EquityOperationType.purchase
                ? 'Corregir compra'
                : 'Corregir venta',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: quantityController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Cantidad'),
                ),
                TextField(
                  controller: priceController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Precio'),
                ),
                if (operation.currencyCode == 'USD')
                  TextField(
                    controller: exchangeController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Tipo de cambio',
                    ),
                  ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: dialogContext,
                      initialDate: date,
                      firstDate: DateTime(1990),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      setDialogState(() => date = picked);
                    }
                  },
                  child: Text('${date.day}/${date.month}/${date.year}'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );

    if (saved != true) return;

    final quantity = double.tryParse(
      quantityController.text.trim().replaceAll(',', '.'),
    );
    final price = double.tryParse(
      priceController.text.trim().replaceAll(',', '.'),
    );
    final exchange = operation.currencyCode == 'USD'
        ? double.tryParse(exchangeController.text.trim().replaceAll(',', '.'))
        : 1.0;

    if (quantity == null ||
        quantity <= 0 ||
        price == null ||
        price <= 0 ||
        exchange == null ||
        exchange <= 0) {
      return;
    }

    final currency = operation.currencyCode == 'USD'
        ? Currency.usd
        : Currency.mxn;
    final repository = ref.read(equityPositionRepositoryProvider);

    if (operation.type == EquityOperationType.purchase) {
      final instrument = EquityInstrument(
        ticker: operation.ticker,
        name: operation.instrumentName,
        currency: currency,
      );
      await repository.updatePurchase(
        EquityPosition(
          id: operation.id,
          instrument: instrument,
          quantity: quantity,
          averagePurchasePrice: price,
          purchaseExchangeRateToMxn: exchange,
          purchasedAt: date,
        ),
      );
    } else {
      await repository.updateSale(
        EquitySale(
          id: operation.id,
          ticker: operation.ticker,
          quantity: quantity,
          salePrice: price,
          saleExchangeRateToMxn: exchange,
          soldAt: date,
        ),
      );
    }

    quantityController.dispose();
    priceController.dispose();
    exchangeController.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final operationsAsync = ref.watch(equityOperationsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Historial de operaciones')),
      body: operationsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('No se pudo cargar el historial: $error')),
        data: (operations) {
          if (operations.isEmpty) {
            return const Center(child: Text('No hay operaciones registradas'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: operations.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final operation = operations[index];
              final isPurchase = operation.type == EquityOperationType.purchase;

              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    child: Icon(
                      isPurchase
                          ? Icons.add_circle_outline
                          : Icons.remove_circle_outline,
                    ),
                  ),
                  title: Text(
                    '${isPurchase ? 'Compra' : 'Venta'} · '
                    '${operation.instrumentName} (${operation.ticker})',
                  ),
                  subtitle: Text(
                    '${operation.quantity.toStringAsFixed(4)} acciones · '
                    '${operation.price.toStringAsFixed(2)} ${operation.currencyCode} · '
                    '${operation.date.day}/${operation.date.month}/${operation.date.year}',
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit') {
                        _edit(context, ref, operation);
                      } else {
                        _confirmDelete(context, ref, operation);
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'edit', child: Text('Corregir')),
                      PopupMenuItem(value: 'delete', child: Text('Eliminar')),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models/currency.dart';
import '../../domain/models/equity_holding.dart';
import '../../domain/models/equity_sale.dart';
import '../portfolio/providers/portfolio_providers.dart';

class AddSalePage extends ConsumerStatefulWidget {
  const AddSalePage({super.key});

  @override
  ConsumerState<AddSalePage> createState() => _AddSalePageState();
}

class _AddSalePageState extends ConsumerState<AddSalePage> {
  final _formKey = GlobalKey<FormState>();
  final _quantityController = TextEditingController();
  final _salePriceController = TextEditingController();
  final _exchangeController = TextEditingController(text: '1');

  EquityHolding? _holding;
  DateTime _soldAt = DateTime.now();
  bool _isSaving = false;

  @override
  void dispose() {
    _quantityController.dispose();
    _salePriceController.dispose();
    _exchangeController.dispose();
    super.dispose();
  }

  double _parseDouble(String value) {
    return double.parse(value.trim().replaceAll(',', '.'));
  }

  String? _requiredPositiveNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Este campo es obligatorio';
    }

    final parsed = double.tryParse(value.trim().replaceAll(',', '.'));
    if (parsed == null || parsed <= 0) {
      return 'Ingresa un número mayor a cero';
    }
    return null;
  }

  Future<void> _chooseSaleDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _soldAt,
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => _soldAt = picked);
    }
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false) || _holding == null) {
      return;
    }

    final quantity = _parseDouble(_quantityController.text);
    if (quantity > _holding!.position.quantity + 0.0000001) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Solo quedan ${_holding!.position.quantity.toStringAsFixed(6)} acciones',
          ),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final instrument = _holding!.position.instrument;
      final exchange = instrument.currency == Currency.mxn
          ? 1.0
          : _parseDouble(_exchangeController.text);

      final sale = EquitySale(
        id: '${instrument.ticker}_${DateTime.now().microsecondsSinceEpoch}',
        ticker: instrument.ticker,
        quantity: quantity,
        salePrice: _parseDouble(_salePriceController.text),
        saleExchangeRateToMxn: exchange,
        soldAt: _soldAt,
      );

      await ref.read(equityPositionRepositoryProvider).addSale(sale);

      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Venta agregada')));
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo guardar la venta: $error')),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final holdingsAsync = ref.watch(equityHoldingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar venta')),
      body: holdingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('No se pudieron cargar las posiciones: $error')),
        data: (holdings) {
          final available = holdings
              .where((holding) => holding.position.quantity > 0)
              .toList();

          if (_holding == null && available.isNotEmpty) {
            _holding = available.first;
          }

          if (available.isEmpty) {
            return const Center(
              child: Text('No tienes acciones disponibles para vender'),
            );
          }

          final isUsd = _holding!.position.instrument.currency == Currency.usd;

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                DropdownButtonFormField<EquityHolding>(
                  initialValue: _holding,
                  decoration: const InputDecoration(
                    labelText: 'Acción',
                    border: OutlineInputBorder(),
                  ),
                  items: available
                      .map(
                        (holding) => DropdownMenuItem(
                          value: holding,
                          child: Text(
                            '${holding.position.instrument.ticker} · '
                            '${holding.position.quantity.toStringAsFixed(4)} acciones',
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _holding = value;
                      _salePriceController.text = value.quote.currentPrice
                          .toStringAsFixed(2);
                      _exchangeController.text = value.quote.exchangeRateToMxn
                          .toStringAsFixed(4);
                    });
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _quantityController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Cantidad vendida',
                    border: OutlineInputBorder(),
                  ),
                  validator: _requiredPositiveNumber,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _salePriceController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Precio de venta',
                    border: OutlineInputBorder(),
                  ),
                  validator: _requiredPositiveNumber,
                ),
                if (isUsd) ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _exchangeController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Tipo de cambio de venta USD/MXN',
                      border: OutlineInputBorder(),
                    ),
                    validator: _requiredPositiveNumber,
                  ),
                ],
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _chooseSaleDate,
                  icon: const Icon(Icons.calendar_today),
                  label: Text(
                    'Venta: ${_soldAt.day}/${_soldAt.month}/${_soldAt.year}',
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _isSaving ? null : _save,
                  child: _isSaving
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Guardar venta'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

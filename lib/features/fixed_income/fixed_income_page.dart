import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models/fixed_income.dart';
import '../portfolio/providers/portfolio_providers.dart';

class FixedIncomePage extends ConsumerWidget {
  const FixedIncomePage({super.key});

  String _formatMxn(double value) {
    final prefix = value < 0 ? r'-$ ' : r'$ ';
    return '$prefix${value.abs().toStringAsFixed(2)} MXN';
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    FixedIncomePosition position,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar instrumento'),
        content: Text('¿Eliminar ${position.name} del portafolio?'),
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

    if (confirmed == true) {
      await ref.read(appDatabaseProvider).deleteFixedIncome(position.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final positionsAsync = ref.watch(fixedIncomesProvider);
    final summaryAsync = ref.watch(fixedIncomeSummaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Renta fija')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const AddFixedIncomePage()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: summaryAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (summary) => positionsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('Error: $error')),
          data: (positions) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Renta fija actual',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _formatMxn(summary.accruedValue),
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text('Invertido: ${_formatMxn(summary.investedAmount)}'),
                      Text(
                        'Ganancia estimada: ${_formatMxn(summary.accruedGain)}',
                      ),
                      Text(
                        'Al vencimiento: ${_formatMxn(summary.projectedValue)}',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Instrumentos',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (positions.isEmpty)
                const Card(
                  child: ListTile(
                    title: Text('Sin instrumentos'),
                    subtitle: Text(
                      'Agrega CETES, BONDDIA, UDIBONOS u otro bono.',
                    ),
                  ),
                ),
              for (final position in positions)
                Card(
                  child: ListTile(
                    title: Text('${position.type.label} · ${position.name}'),
                    subtitle: Text(
                      '${position.annualRatePercent.toStringAsFixed(2)}% anual · '
                      '${position.frequency.label} · '
                      '${position.remainingDays} días restantes',
                    ),
                    trailing: SizedBox(
                      width: 150,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  _formatMxn(position.accruedValue),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'Vence ${position.maturityDate.day}/${position.maturityDate.month}/${position.maturityDate.year}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'delete') {
                                _confirmDelete(context, ref, position);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Eliminar'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class AddFixedIncomePage extends ConsumerStatefulWidget {
  const AddFixedIncomePage({super.key});

  @override
  ConsumerState<AddFixedIncomePage> createState() => _AddFixedIncomePageState();
}

class _AddFixedIncomePageState extends ConsumerState<AddFixedIncomePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _lotsController = TextEditingController(text: '1');
  final _rateController = TextEditingController();
  final _purchaseUdiController = TextEditingController();
  final _currentUdiController = TextEditingController();
  final _projectedUdiController = TextEditingController();

  FixedIncomeType _type = FixedIncomeType.cetes;
  FixedIncomeFrequency _frequency = FixedIncomeFrequency.none;
  DateTime _startDate = DateTime.now();
  DateTime _maturityDate = DateTime.now().add(const Duration(days: 28));
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _lotsController.dispose();
    _rateController.dispose();
    _purchaseUdiController.dispose();
    _currentUdiController.dispose();
    _projectedUdiController.dispose();
    super.dispose();
  }

  double _parseDouble(String value) {
    return double.parse(value.trim().replaceAll(',', '.'));
  }

  String? _positiveNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Este campo es obligatorio';
    }
    final parsed = double.tryParse(value.trim().replaceAll(',', '.'));
    if (parsed == null || parsed <= 0) {
      return 'Ingresa un número mayor a cero';
    }
    return null;
  }

  String? _positiveInteger(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Este campo es obligatorio';
    }
    final parsed = int.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'Ingresa un entero mayor a cero';
    }
    return null;
  }

  Future<void> _chooseDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _maturityDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;

    setState(() {
      if (isStart) {
        _startDate = picked;
        if (_maturityDate.isBefore(_startDate)) {
          _maturityDate = _startDate.add(const Duration(days: 28));
        }
      } else {
        _maturityDate = picked;
      }
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_maturityDate.isBefore(_startDate) ||
        _maturityDate.isAtSameMomentAs(_startDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El vencimiento debe ser posterior al inicio'),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final purchasesCount = int.parse(_lotsController.text.trim());
      final now = DateTime.now().microsecondsSinceEpoch;
      final name = _nameController.text.trim().isEmpty
          ? _type.label
          : _nameController.text.trim();
      final amount = _parseDouble(_amountController.text);
      final annualRate = _parseDouble(_rateController.text);
      final purchaseUdi =
          _type == FixedIncomeType.udibonos &&
              _purchaseUdiController.text.isNotEmpty
          ? _parseDouble(_purchaseUdiController.text)
          : null;
      final currentUdi =
          _type == FixedIncomeType.udibonos &&
              _currentUdiController.text.isNotEmpty
          ? _parseDouble(_currentUdiController.text)
          : null;
      final projectedUdi =
          _type == FixedIncomeType.udibonos &&
              _projectedUdiController.text.isNotEmpty
          ? _parseDouble(_projectedUdiController.text)
          : null;

      for (var i = 0; i < purchasesCount; i++) {
        final position = FixedIncomePosition(
          id: '${_type.name}_${now}_$i',
          type: _type,
          name: name,
          purchaseAmount: amount,
          annualRatePercent: annualRate,
          startDate: _startDate,
          maturityDate: _maturityDate,
          frequency: _frequency,
          currency: FixedIncomeCurrency.mxn,
          purchaseUdiValue: purchaseUdi,
          currentUdiValue: currentUdi,
          projectedUdiValue: projectedUdi,
        );

        await ref.read(appDatabaseProvider).upsertFixedIncome(position);
      }
      if (!mounted) return;
      final purchaseLabel = purchasesCount == 1 ? 'compra' : 'compras';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Se agregaron $purchasesCount $purchaseLabel')),
      );
      Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar renta fija')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<FixedIncomeType>(
              initialValue: _type,
              decoration: const InputDecoration(
                labelText: 'Tipo de instrumento',
                border: OutlineInputBorder(),
              ),
              items: FixedIncomeType.values
                  .map(
                    (type) =>
                        DropdownMenuItem(value: type, child: Text(type.label)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _type = value;
                  if (_nameController.text.isEmpty) {
                    _nameController.text = value.label;
                  }
                  if (value == FixedIncomeType.bonddia) {
                    _frequency = FixedIncomeFrequency.none;
                  }
                  if (value == FixedIncomeType.cetes) {
                    _frequency = FixedIncomeFrequency.none;
                  }
                });
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre o serie',
                hintText: 'CETES 28, BONDDIA, UDIBONO...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Monto por compra MXN',
                border: OutlineInputBorder(),
              ),
              validator: _positiveNumber,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _lotsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número de compras iguales',
                helperText: 'Registra varias compras del mismo instrumento',
                border: OutlineInputBorder(),
              ),
              validator: _positiveInteger,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _rateController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Tasa anual',
                suffixText: '%',
                border: OutlineInputBorder(),
              ),
              validator: _positiveNumber,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<FixedIncomeFrequency>(
              initialValue: _frequency,
              decoration: const InputDecoration(
                labelText: 'Periodicidad',
                border: OutlineInputBorder(),
              ),
              items: FixedIncomeFrequency.values
                  .map(
                    (frequency) => DropdownMenuItem(
                      value: frequency,
                      child: Text(frequency.label),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _frequency = value);
              },
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => _chooseDate(true),
              icon: const Icon(Icons.calendar_today),
              label: Text(
                'Inicio: ${_startDate.day}/${_startDate.month}/${_startDate.year}',
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => _chooseDate(false),
              icon: const Icon(Icons.event),
              label: Text(
                'Vencimiento: ${_maturityDate.day}/${_maturityDate.month}/${_maturityDate.year}',
              ),
            ),
            const SizedBox(height: 16),
            if (_type == FixedIncomeType.udibonos) ...[
              const SizedBox(height: 16),
              TextFormField(
                controller: _purchaseUdiController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Valor UDI al comprar',
                  border: OutlineInputBorder(),
                ),
                validator: _positiveNumber,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _currentUdiController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Valor UDI actual',
                  border: OutlineInputBorder(),
                ),
                validator: _positiveNumber,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _projectedUdiController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Valor UDI proyectado al vencimiento',
                  border: OutlineInputBorder(),
                ),
                validator: _positiveNumber,
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _isSaving ? null : _save,
              child: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Guardar instrumento'),
            ),
          ],
        ),
      ),
    );
  }
}

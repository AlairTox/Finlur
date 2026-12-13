import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models/currency.dart';
import '../../domain/models/equity_instrument.dart';
import '../../domain/models/equity_position.dart';
import '../../domain/models/equity_quote.dart';
import '../../domain/market/yahoo_models.dart';
import '../portfolio/providers/portfolio_providers.dart';

class AddPositionPage extends ConsumerStatefulWidget {
  const AddPositionPage({
    super.key,
    this.initialTicker,
    this.initialName,
    this.initialCurrency,
    this.lockInstrument = false,
  });

  final String? initialTicker;
  final String? initialName;
  final Currency? initialCurrency;
  final bool lockInstrument;

  @override
  ConsumerState<AddPositionPage> createState() => _AddPositionPageState();
}

class _AddPositionPageState extends ConsumerState<AddPositionPage> {
  final _formKey = GlobalKey<FormState>();
  final _searchController = TextEditingController();
  String _searchQuery = '';
  bool _isLoadingYahoo = false;
  final _tickerController = TextEditingController();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _purchasePriceController = TextEditingController();
  final _purchaseExchangeController = TextEditingController(text: '1');
  final _currentPriceController = TextEditingController();
  final _currentExchangeController = TextEditingController(text: '1');

  Currency _currency = Currency.mxn;
  DateTime _purchasedAt = DateTime.now();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final initialTicker = widget.initialTicker?.trim();
    if (initialTicker != null && initialTicker.isNotEmpty) {
      _tickerController.text = initialTicker.toUpperCase();
      _nameController.text = widget.initialName?.trim() ?? '';
      _currency = widget.initialCurrency ?? Currency.mxn;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadInitialInstrumentData(initialTicker.toUpperCase());
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tickerController.dispose();
    _nameController.dispose();
    _quantityController.dispose();
    _purchasePriceController.dispose();
    _purchaseExchangeController.dispose();
    _currentPriceController.dispose();
    _currentExchangeController.dispose();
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

  Future<void> _choosePurchaseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchasedAt,
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => _purchasedAt = picked);
    }
  }

  Future<void> _selectYahooInstrument(InstrumentSearchResult result) async {
    setState(() {
      _isLoadingYahoo = true;
      _tickerController.text = result.ticker;
      _nameController.text = result.name;
      _currency = result.currency;
    });

    try {
      final data = await ref
          .read(yahooMarketRepositoryProvider)
          .getInstrumentData(result.ticker);
      if (!mounted) return;

      setState(() {
        _currentPriceController.text = data.currentPrice.toStringAsFixed(4);
        _currentExchangeController.text = data.exchangeRateToMxn
            .toStringAsFixed(6);
        _purchaseExchangeController.text = data.exchangeRateToMxn
            .toStringAsFixed(6);
        if (_purchasePriceController.text.trim().isEmpty) {
          _purchasePriceController.text = data.currentPrice.toStringAsFixed(4);
        }
        _currency = result.currency;
      });
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo cargar el precio: $error')),
      );
    } finally {
      if (mounted) setState(() => _isLoadingYahoo = false);
    }
  }

  Future<void> _loadInitialInstrumentData(String ticker) async {
    setState(() => _isLoadingYahoo = true);
    try {
      final data = await ref
          .read(yahooMarketRepositoryProvider)
          .getInstrumentData(ticker);
      if (!mounted) return;

      setState(() {
        _currentPriceController.text = data.currentPrice.toStringAsFixed(4);
        _currentExchangeController.text = data.exchangeRateToMxn
            .toStringAsFixed(6);
        _purchaseExchangeController.text = data.exchangeRateToMxn
            .toStringAsFixed(6);
        if (_purchasePriceController.text.trim().isEmpty) {
          _purchasePriceController.text = data.currentPrice.toStringAsFixed(4);
        }
      });
    } catch (_) {
      // If Yahoo fails, keep user-entered values and allow manual purchase price.
    } finally {
      if (mounted) setState(() => _isLoadingYahoo = false);
    }
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_tickerController.text.trim().isEmpty ||
        _nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Primero selecciona un instrumento desde Yahoo'),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final ticker = _tickerController.text.trim().toUpperCase();
      final purchaseExchange = _currency == Currency.mxn
          ? 1.0
          : _parseDouble(_purchaseExchangeController.text);
      final currentExchange = _currency == Currency.mxn
          ? 1.0
          : _parseDouble(_currentExchangeController.text);

      final instrument = EquityInstrument(
        ticker: ticker,
        name: _nameController.text.trim(),
        currency: _currency,
      );

      final position = EquityPosition(
        id: '${ticker}_${DateTime.now().microsecondsSinceEpoch}',
        instrument: instrument,
        quantity: _parseDouble(_quantityController.text),
        averagePurchasePrice: _parseDouble(_purchasePriceController.text),
        purchaseExchangeRateToMxn: purchaseExchange,
        purchasedAt: _purchasedAt,
      );

      final quote = EquityQuote(
        ticker: ticker,
        currentPrice: _parseDouble(_currentPriceController.text),
        exchangeRateToMxn: currentExchange,
        updatedAt: DateTime.now(),
      );

      await ref
          .read(equityPositionRepositoryProvider)
          .addPurchase(
            instrument: instrument,
            position: position,
            quote: quote,
          );

      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Compra agregada')));
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo guardar la compra: $error')),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isInstrumentLocked =
        widget.lockInstrument && (widget.initialTicker?.isNotEmpty ?? false);
    final searchAsync = ref.watch(yahooSearchProvider(_searchQuery));

    return Scaffold(
      appBar: AppBar(title: const Text('Agregar compra')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (!isInstrumentLocked) ...[
              TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                decoration: const InputDecoration(
                  labelText: 'Buscar instrumento en Yahoo',
                  hintText: 'Apple, AAPL, Coca Cola...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (value) {
                  setState(() => _searchQuery = value.trim());
                },
              ),
              const SizedBox(height: 8),
              if (_isLoadingYahoo) const LinearProgressIndicator(),
              searchAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (error, _) => Text('Error de búsqueda: $error'),
                data: (results) => Column(
                  children: [
                    for (final result in results)
                      ListTile(
                        leading: const Icon(Icons.public),
                        title: Text(result.name),
                        subtitle: Text(
                          '${result.ticker} · ${result.exchange} · '
                          '${result.currency.isoCode}',
                        ),
                        trailing: const Icon(Icons.arrow_forward),
                        onTap: () => _selectYahooInstrument(result),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ] else if (_isLoadingYahoo) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 16),
            ],
            TextFormField(
              controller: _tickerController,
              readOnly: true,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Ticker',
                hintText: 'AAPL o KOFUBL.MX',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Ingresa un ticker';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                hintText: 'Apple o Coca-Cola FEMSA',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Ingresa el nombre del instrumento';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: ValueKey(_currency),
              initialValue: _currency.isoCode,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Moneda del instrumento',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _quantityController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Cantidad',
                border: OutlineInputBorder(),
              ),
              validator: _requiredPositiveNumber,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _purchasePriceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Precio de esta compra',
                border: OutlineInputBorder(),
              ),
              validator: _requiredPositiveNumber,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _currentPriceController,
              readOnly: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Precio actual',
                border: OutlineInputBorder(),
              ),
              validator: _requiredPositiveNumber,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _choosePurchaseDate,
              icon: const Icon(Icons.calendar_today),
              label: Text(
                'Compra: ${_purchasedAt.day}/${_purchasedAt.month}/${_purchasedAt.year}',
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
                  : const Text('Guardar compra'),
            ),
          ],
        ),
      ),
    );
  }
}

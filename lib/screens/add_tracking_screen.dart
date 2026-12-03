import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/product.dart';
import 'package:nutrifood/models/tracked_product.dart';
import 'package:nutrifood/providers/tracking_provider.dart';
import 'package:nutrifood/services/product_service.dart';
import 'package:provider/provider.dart';

class AddTrackingScreen extends StatefulWidget {
  const AddTrackingScreen({required this.code, super.key});

  final String code;

  @override
  State<AddTrackingScreen> createState() => _AddTrackingScreenState();
}

class _AddTrackingScreenState extends State<AddTrackingScreen> {
  late Future<Product> _future;
  DateTime? _expiryDate;
  StorageLocation _location = StorageLocation.closet;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _future = ProductService().fetchProduct(widget.code);
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expiryDate ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) setState(() => _expiryDate = picked);
  }

  Future<void> _save(Product product) async {
    final expiryDate = _expiryDate;
    if (expiryDate == null) return;

    setState(() => _saving = true);
    await context.read<TrackingProvider>().add(
      TrackedProduct(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        code: widget.code,
        name: product.name,
        imageUrl: product.imageUrl,
        status: TrackingStatus.active,
        location: _location,
        expiryDate: expiryDate,
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ajouter un suivi")),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: FutureBuilder<Product>(
            future: _future,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return const Center(child: Text('Erreur de chargement'));
              }
              final product = snapshot.data!;
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (product.imageUrl != null)
                    SizedBox(
                      height: 220,
                      child: Image.network(
                        product.imageUrl!,
                        fit: BoxFit.contain,
                      ),
                    ),
                  const SizedBox(height: 16),
                  Text(
                    product.name ?? 'Produit inconnu',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  if (product.brands != null) Text(product.brands!),
                  const SizedBox(height: 24),
                  Text(
                    'Où est-il rangé ?',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final location in StorageLocation.values)
                        ChoiceChip(
                          avatar: location.icon,
                          label: Text(location.label),
                          selected: _location == location,
                          onSelected: (_) =>
                              setState(() => _location = location),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.event),
                    label: Text(
                      _expiryDate == null
                          ? 'Choisir la date de péremption'
                          : 'Périme le ${_formatDate(_expiryDate!)}',
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _expiryDate == null || _saving
                        ? null
                        : () => _save(product),
                    child: const Text('Enregistrer'),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

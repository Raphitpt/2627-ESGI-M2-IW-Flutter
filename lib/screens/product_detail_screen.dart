import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/product.dart';
import 'package:nutrifood/providers/favorites_provider.dart';
import 'package:nutrifood/services/product_service.dart';
import 'package:provider/provider.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({required this.product, super.key});

  final Product product;
  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late Future<Product> _future;

  @override
  void initState() {
    super.initState();
    _future = ProductService().fetchProduct(widget.product.code);
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.watch<FavoritesProvider>().isFavorite(
      widget.product.code,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Détail du produit'),
        actions: [
          IconButton(
            onPressed: () => context.read<FavoritesProvider>().toggle(
              widget.product.code,
            ),
            icon: Icon(
              Icons.star,
              color: isFavorite ? Colors.amber : Colors.grey,
            ),
          ),
        ],
      ),
      body: FutureBuilder<Product>(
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
              AspectRatio(
                aspectRatio: 1,
                child: product.imageUrl != null
                    ? Image.network(product.imageUrl!)
                    : const Icon(Icons.fastfood),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      product.name ?? 'Produit inconnu',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  if (product.nutriscoreGrade != null)
                    SvgPicture.network(
                      product.nutriscoreAssetGradeUrl(),
                      height: 40,
                    ),
                ],
              ),
              if (product.brands != null || product.quantity != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    [
                      product.brands,
                      product.quantity,
                    ].whereType<String>().join(' · '),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  if (product.novaGroup != null)
                    Chip(label: Text('NOVA ${product.novaGroup}')),
                  if (product.ecoscoreGrade != null &&
                      product.ecoscoreGrade != 'unknown')
                    Chip(
                      label: Text(
                        'Eco-Score ${product.ecoscoreGrade!.toUpperCase()}',
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Valeurs nutritionnelles (pour 100 g)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              _nutrientRow('Énergie', product.energyKcal, 'kcal'),
              _nutrientRow('Matières grasses', product.fat, 'g'),
              _nutrientRow('dont saturées', product.saturatedFat, 'g'),
              _nutrientRow('Glucides', product.carbohydrates, 'g'),
              _nutrientRow('dont sucres', product.sugars, 'g'),
              _nutrientRow('Protéines', product.proteins, 'g'),
              _nutrientRow('Sel', product.salt, 'g'),
              if (product.allergens.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'Allergènes',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final allergen in product.allergens)
                      Chip(label: Text(allergen)),
                  ],
                ),
              ],
              if (product.ingredientsText != null) ...[
                const SizedBox(height: 16),
                Text(
                  'Ingrédients',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(product.ingredientsText!),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _nutrientRow(String label, double? value, String unit) {
    if (value == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label), Text('$value $unit')],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/product.dart';
import 'package:nutrifood/models/tracked_product.dart';
import 'package:nutrifood/providers/tracking_provider.dart';
import 'package:nutrifood/screens/product_detail_screen.dart';
import 'package:nutrifood/widgets/tracked_product_card.dart';
import 'package:provider/provider.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  StorageLocation? _filter;

  @override
  Widget build(BuildContext context) {
    final tracking = context.watch<TrackingProvider>();
    final all = tracking.items;

    if (tracking.isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Chargement…'),
          ],
        ),
      );
    }
    if (all.isEmpty) {
      return const Center(
        child: Text("Aucun produit suivi, scanne un code-barres"),
      );
    }

    final products = _filter == null
        ? all
        : all.where((p) => p.location == _filter).toList();

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            spacing: 8,
            children: [
              ChoiceChip(
                label: Text('Tous (${all.length})'),
                selected: _filter == null,
                onSelected: (_) => setState(() => _filter = null),
              ),
              for (final location in StorageLocation.values)
                ChoiceChip(
                  avatar: location.icon,
                  label: Text(
                    '${location.label} '
                    '(${all.where((p) => p.location == location).length})',
                  ),
                  selected: _filter == location,
                  onSelected: (_) => setState(() => _filter = location),
                ),
            ],
          ),
        ),
        Expanded(
          child: products.isEmpty
              ? const Center(child: Text('Aucun produit dans ce lieu'))
              : ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (BuildContext context, int index) {
                    final product = products[index];

                    return TrackedProductCard(
                      item: product,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailScreen(
                              product: Product(code: product.code),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}

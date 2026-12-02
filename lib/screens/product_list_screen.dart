import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/product.dart';
import 'package:nutrifood/providers/tracking_provider.dart';
import 'package:nutrifood/screens/product_detail_screen.dart';
import 'package:nutrifood/widgets/tracked_product_card.dart';
import 'package:provider/provider.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tracking = context.watch<TrackingProvider>();
    final products = tracking.items;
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
    if (products.isEmpty) {
      return const Center(
        child: Text("Aucun produit suivi, scanne un code-barres"),
      );
    }
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (BuildContext context, int index) {
        final product = products[index];

        return TrackedProductCard(
          item: product,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    ProductDetailScreen(product: Product(code: product.code)),
              ),
            );
          },
        );
      },
    );
  }
}

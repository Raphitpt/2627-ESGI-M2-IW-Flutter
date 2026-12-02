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
    final products = context.watch<TrackingProvider>().items;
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

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: product.imageUrl != null
            ? Image.network(product.imageUrl!, width: 56, fit: BoxFit.cover)
            : Icon(Icons.fastfood),
        title: Text(product.name ?? 'Produit inconnu'),
        subtitle: Text(
          [product.brands, product.quantity].whereType<String>().join(' · '),
        ),
        trailing: product.nutriscoreGrade != null
            ? SvgPicture.network(product.nutriscoreAssetGradeUrl())
            : null,
        onTap: onTap,
      ),
    );
  }
}

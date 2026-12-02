import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/product.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({required this.product, super.key});

  final Product product;
  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool _isChecked = false;
  @override
  Widget build(BuildContext context) {
    final imageUrl = widget.product.imageUrl;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.name ?? 'Produit inconnu'),
        actions: [
          IconButton(
            onPressed: _isChecked
                ? () => setState(() => _isChecked = false)
                : () => setState(() => _isChecked = true),
            icon: _isChecked
                ? Icon(Icons.star, color: Colors.amber)
                : Icon(Icons.star, color: Colors.grey),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: imageUrl != null
                ? Image.network(imageUrl)
                : Icon(Icons.fastfood),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.product.name ?? 'Produit inconnu',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              if (widget.product.nutriscoreGrade != null)
                SvgPicture.network(
                  widget.product.nutriscoreAssetGradeUrl(),
                  height: 40,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

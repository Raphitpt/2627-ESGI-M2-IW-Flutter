import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/product.dart';
import 'package:nutrifood/providers/favorites_provider.dart';
import 'package:nutrifood/screens/product_detail_screen.dart';
import 'package:nutrifood/services/product_service.dart';
import 'package:nutrifood/widgets/product.dart';
import 'package:provider/provider.dart';

/// Liste des produits mis en favori (étoile de l'écran de détail).
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final codes = context.watch<FavoritesProvider>().codes;

    if (codes.isEmpty) {
      return const Center(child: Text('Aucun favori pour le moment'));
    }

    return ListView.builder(
      itemCount: codes.length,
      itemBuilder: (context, index) {
        final code = codes[index];
        return _FavoriteTile(key: ValueKey(code), code: code);
      },
    );
  }
}

/// Les favoris ne gardent que le code-barres : chaque ligne recharge son
/// produit depuis l'API.
class _FavoriteTile extends StatefulWidget {
  const _FavoriteTile({required this.code, super.key});

  final String code;

  @override
  State<_FavoriteTile> createState() => _FavoriteTileState();
}

class _FavoriteTileState extends State<_FavoriteTile> {
  late final Future<Product> _future;

  @override
  void initState() {
    super.initState();
    _future = ProductService().fetchProduct(widget.code);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Product>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Card(
            child: ListTile(
              leading: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              title: Text('Chargement…'),
            ),
          );
        }
        if (snapshot.hasError) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.error_outline),
              title: Text('Produit ${widget.code}'),
              subtitle: const Text('Erreur de chargement'),
            ),
          );
        }
        final product = snapshot.data!;
        return ProductCard(
          product: product,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailScreen(product: product),
              ),
            );
          },
        );
      },
    );
  }
}

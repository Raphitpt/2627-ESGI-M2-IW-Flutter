import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/product.dart';
import 'package:nutrifood/providers/favorites_provider.dart';
import 'package:provider/provider.dart';
import 'package:nutrifood/screens/product_detail_screen.dart';
import 'package:nutrifood/screens/product_list_screen.dart';
import 'package:nutrifood/screens/scanner_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _playBeep() async {
    final player = AudioPlayer();
    player.onPlayerComplete.first.then((_) => player.dispose());
    await player.play(AssetSource('sounds/beep.wav'));
  }

  @override
  Widget build(BuildContext context) {
    final favoritesCount = context.watch<FavoritesProvider>().count;

    return Scaffold(
      appBar: AppBar(title: const Text('NutriFood App')),
      body: const ProductListScreen(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final code = await Navigator.push<String>(
            context,
            MaterialPageRoute(builder: (context) => const ScannerScreen()),
          );
          if (code == null) return;
          _playBeep();
          if (!context.mounted) return;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ProductDetailScreen(product: Product(code: code)),
            ),
          );
        },
        child: const Icon(Icons.barcode_reader),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: favoritesCount > 0,
              label: Text('$favoritesCount'),
              child: const Icon(Icons.favorite),
            ),
            label: 'Favoris',
          ),
        ],
      ),
    );
  }
}

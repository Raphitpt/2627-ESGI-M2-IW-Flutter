import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/providers/favorites_provider.dart';
import 'package:nutrifood/screens/add_tracking_screen.dart';
import 'package:nutrifood/screens/favorites_screen.dart';
import 'package:nutrifood/screens/product_list_screen.dart';
import 'package:nutrifood/screens/recipe_screen.dart';
import 'package:nutrifood/screens/scanner_screen.dart';
import 'package:nutrifood/screens/stats_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  static const _titles = ['BonAvant', 'Mon bilan', 'Mes favoris'];

  Future<void> _playBeep() async {
    final player = AudioPlayer();
    player.onPlayerComplete.first.then((_) => player.dispose());
    await player.play(AssetSource('sounds/beep.wav'));
  }

  @override
  Widget build(BuildContext context) {
    final favoritesCount = context.watch<FavoritesProvider>().count;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_tabIndex]),
        actions: [
          if (_tabIndex == 0)
            IconButton(
              tooltip: 'Que cuisiner ?',
              icon: const Icon(Icons.restaurant_menu),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RecipeScreen()),
              ),
            ),
        ],
      ),
      body: IndexedStack(
        index: _tabIndex,
        children: const [ProductListScreen(), StatsScreen(), FavoritesScreen()],
      ),
      floatingActionButton: _tabIndex == 0
          ? FloatingActionButton(
              onPressed: () async {
                final code = await Navigator.push<String>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ScannerScreen(),
                  ),
                );
                if (code == null) return;
                _playBeep();
                if (!context.mounted) return;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AddTrackingScreen(code: code),
                  ),
                );
              },
              child: const Icon(Icons.barcode_reader),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabIndex,
        onTap: (index) => setState(() => _tabIndex = index),
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Bilan',
          ),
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

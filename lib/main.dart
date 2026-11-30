import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/product.dart';
import 'package:nutrifood/widgets/product.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Projet Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: Scaffold(
        body: ListView(
          children: [
            ProductCard(
              product: Product(
                code: '3046920011334',
                name: 'Champs-Élysées',
                brands: 'Lindt',
                quantity: '469 g',
                nutriscoreGrade: 'b',
                imageUrl: 'https://images.openfoodfacts.net/images/products/304/692/001/1334/front_fr.50.200.jpg',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

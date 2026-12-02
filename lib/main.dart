import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/database/app_database.dart';
import 'package:nutrifood/providers/favorites_provider.dart';
import 'package:nutrifood/providers/tracking_provider.dart';
import 'package:provider/provider.dart';
import 'package:nutrifood/screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        Provider<AppDatabase>(
          create: (_) => AppDatabase(),
          dispose: (_, db) => db.close(),
        ),
        ChangeNotifierProvider(
          create: (context) => TrackingProvider(context.read<AppDatabase>()),
        ),
      ],
      child: const App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriFood App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const HomeScreen(),
    );
  }
}

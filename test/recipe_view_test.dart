import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/widgets/recipe_view.dart';

void main() {
  testWidgets(
    'met en forme une recette au format Titre / Ingrédients / Étapes',
    (tester) async {
      const text = '''Titre : Pâtes au saumon fumé
Ingrédients :
- 100 g de pâtes coquillettes
- 2 tranches de saumon fumé
- sel, poivre
Étapes :
1. Fais cuire les pâtes dans l'eau salée.
2. Coupe le saumon en lanières
et ajoute-le hors du feu.
3. Sers aussitôt.''';

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: RecipeView(text: text)),
        ),
      );

      expect(find.text('Pâtes au saumon fumé'), findsOneWidget);
      expect(find.text('Ingrédients'), findsOneWidget);
      expect(find.text('Étapes'), findsOneWidget);
      expect(find.text('100 g de pâtes coquillettes'), findsOneWidget);
      expect(
        find.text("Coupe le saumon en lanières et ajoute-le hors du feu."),
        findsOneWidget,
      );
      expect(find.text('3'), findsOneWidget);
    },
  );

  testWidgets('retire le gras markdown et reconnaît les listes à puces', (
    tester,
  ) async {
    const text = '''**Poulet à la cocotte**
**Ingrédients:**
* 1 kg de poulet
**Instructions:**
1. Coupe le poulet.''';

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: RecipeView(text: text)),
      ),
    );

    expect(find.text('Poulet à la cocotte'), findsOneWidget);
    expect(find.text('Ingrédients'), findsOneWidget);
    expect(find.text('Étapes'), findsOneWidget);
    expect(find.text('1 kg de poulet'), findsOneWidget);
    expect(find.textContaining('**'), findsNothing);
  });
}

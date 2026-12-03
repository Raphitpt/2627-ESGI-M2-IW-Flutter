import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:flutter_edge_ai_litertlm/flutter_edge_ai_litertlm.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/providers/tracking_provider.dart';
import 'package:nutrifood/utils/chrome_ai_stub.dart'
    if (dart.library.js_interop) 'package:nutrifood/utils/chrome_ai_web.dart';
import 'package:nutrifood/widgets/recipe_view.dart';
import 'package:provider/provider.dart';

enum _Step { idle, installing, generating, done, error }

class RecipeScreen extends StatefulWidget {
  const RecipeScreen({super.key});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  _Step _step = _Step.idle;
  int _progress = 0;
  String _recipe = '';
  String? _error;
  InferenceModel? _model;
  // Web uniquement : null = vérification en cours.
  bool? _chromeAi = kIsWeb ? null : false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      chromeAiAvailable().then((ok) {
        if (mounted) setState(() => _chromeAi = ok);
      });
    }
  }

  @override
  void dispose() {
    _model?.close();
    super.dispose();
  }

  Future<void> _generateWithChrome(List<String> ingredients) async {
    setState(() {
      _step = _Step.installing;
      _progress = 0;
      _recipe = '';
      _error = null;
    });
    try {
      final tokens = chromeAiGenerate(
        _prompt(ingredients),
        onProgress: (p) {
          if (mounted) setState(() => _progress = p);
        },
      );
      await for (final token in tokens) {
        if (!mounted) return;
        setState(() {
          _step = _Step.generating;
          _recipe += token;
        });
      }
      if (mounted) setState(() => _step = _Step.done);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = '$e';
          _step = _Step.error;
        });
      }
    }
  }

  Future<void> _generate(List<String> ingredients) async {
    if (kIsWeb) return _generateWithChrome(ingredients);
    setState(() {
      _step = _Step.installing;
      _progress = 0;
      _recipe = '';
      _error = null;
    });

    try {
      final model = await _loadModel();
      if (model == null) {
        if (mounted) setState(() => _step = _Step.idle);
        return;
      }
      if (!mounted) return;
      setState(() => _step = _Step.generating);

      final chat = await model.openChat(
        maxOutputTokens: 800,
        temperature: 0.3,
        topK: 20,
      );
      await chat.addQueryChunk(
        Message.text(text: _prompt(ingredients), isUser: true),
      );

      await for (final response in chat.generateChatResponseAsync()) {
        if (response is TextResponse && mounted) {
          setState(() => _recipe += response.token);
        }
      }
      await chat.close();
      if (mounted) setState(() => _step = _Step.done);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = '$e';
          _step = _Step.error;
        });
      }
    }
  }

  Future<InferenceModel?> _loadModel() async {
    final loaded = _model;
    if (loaded != null && !loaded.isClosed) return loaded;

    final active = FlutterEdgeAi.activeModelSpec?.name.toLowerCase() ?? '';
    if (!active.contains('gemma-4')) {
      if (!await _confirmDownload()) return null;

      final build = kIsWeb
          ? LiteRtLmModels.gemma4E2bIt.webGpu
          : LiteRtLmModels.gemma4E2bIt.generic;
      await FlutterEdgeAi.installModelFromCatalog(build).withProgress((p) {
        if (mounted) setState(() => _progress = p.toInt());
      }).install();
    }
    return _model = await FlutterEdgeAi.getActiveModel(maxTokens: 2048);
  }

  Future<bool> _confirmDownload() async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Télécharger le modèle ?'),
        content: const Text(
          "Pour proposer une recette, BonAvant télécharge un modèle d'IA "
          "d'environ 2,3 Go. C'est fait une seule fois : il reste ensuite sur "
          'ton appareil et fonctionne sans connexion. '
          'Mieux vaut être en Wi-Fi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Télécharger'),
          ),
        ],
      ),
    );
    return accepted ?? false;
  }

  String _cleanName(String name) => name
      .replaceAll(
        RegExp(r'\s*\d+([.,]\d+)?\s*(kg|g|l|cl|ml)\b', caseSensitive: false),
        '',
      )
      .trim();

  String _prompt(List<String> ingredients) {
    final list = ingredients.map(_cleanName).join(', ');
    return 'Tu es un cuisinier. Réponds uniquement en français.\n'
        'Produits disponibles : $list.\n\n'
        'Règles :\n'
        '- Utilise TOUS les produits disponibles.\n'
        "- N'utilise AUCUN autre ingrédient principal (pas de viande, pas de "
        'poisson, pas de légume en plus).\n'
        "- Tu peux seulement ajouter : sel, poivre, huile, beurre, eau, ail, "
        'citron, crème.\n'
        '- Recette simple pour une personne, 4 étapes maximum.\n\n'
        'Exemple pour "riz, thon" :\n'
        'Titre : Riz au thon\n'
        'Ingrédients :\n'
        '- 100 g de riz\n'
        '- 1 boîte de thon\n'
        "- 1 cuillère à soupe d'huile\n"
        '- sel, poivre\n'
        'Étapes :\n'
        "1. Fais cuire le riz dans l'eau salée.\n"
        '2. Égoutte le thon.\n'
        "3. Mélange le riz et le thon avec l'huile.\n"
        '4. Assaisonne et sers.\n\n'
        'Maintenant, la recette pour : $list.\n'
        'Titre :';
  }

  @override
  Widget build(BuildContext context) {
    final soon = context
        .watch<TrackingProvider>()
        .items
        .where((p) => p.daysLeft >= 0 && p.daysLeft <= 3)
        .toList();
    final names = soon.map((p) => p.name ?? 'produit').toList();
    final busy = _step == _Step.installing || _step == _Step.generating;

    if (_chromeAi == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Que cuisiner ?')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (kIsWeb && _chromeAi == false) {
      return Scaffold(
        appBar: AppBar(title: const Text('Que cuisiner ?')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.devices, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    'Génération de recettes indisponible sur ce navigateur',
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "L'IA fonctionne directement sur ton appareil. Sur le web, "
                    "elle utilise le modèle intégré à Chrome, indisponible ici. "
                    'Ouvre BonAvant avec Chrome sur ordinateur, ou télécharge '
                    "l'application mobile.",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Que cuisiner ?')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'À consommer dans les 3 jours',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (soon.isEmpty)
                const Text(
                  'Aucun produit ne périme bientôt : rien à cuisiner !',
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [for (final n in names) Chip(label: Text(n))],
                ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: soon.isEmpty || busy ? null : () => _generate(names),
                icon: const Icon(Icons.restaurant_menu),
                label: const Text('Générer une recette'),
              ),
              const SizedBox(height: 16),
              if (_step == _Step.installing) ...[
                Text(
                  'Téléchargement du modèle (une seule fois) : $_progress %',
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: _progress / 100),
              ],
              if (_step == _Step.generating && _recipe.isEmpty) ...[
                const Text(
                  'Préparation du modèle sur ta carte graphique. '
                  "Ça peut prendre jusqu'à une minute la première fois, "
                  "puis la recette s'affiche au fur et à mesure.",
                ),
                const SizedBox(height: 8),
                const LinearProgressIndicator(),
              ],
              if (_recipe.isNotEmpty) RecipeView(text: _recipe),
              if (_step == _Step.done)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    "Recette générée par une IA sur ton appareil : c'est une "
                    'suggestion, vérifie les quantités et la cuisson.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              if (_step == _Step.error)
                Text(
                  'Erreur : $_error',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

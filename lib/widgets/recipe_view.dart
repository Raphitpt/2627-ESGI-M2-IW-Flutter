import 'package:material_ui/material_ui.dart';

enum _Kind { title, section, ingredient, step, text }

class _Block {
  _Block(this.kind, this.text, [this.number]);

  final _Kind kind;
  String text;
  final int? number;
}

class RecipeView extends StatelessWidget {
  const RecipeView({super.key, required this.text});

  final String text;

  static final _sectionRegExp = RegExp(
    r'^(ingr[ée]dients?|[ée]tapes?|instructions?|pr[ée]paration)\s*(\(.*\))?\s*:?$',
    caseSensitive: false,
  );
  static final _titleRegExp = RegExp(r'^titre\s*:\s*', caseSensitive: false);
  static final _stepRegExp = RegExp(r'^(\d+)\s*[.)]\s*(.*)$');
  static final _bulletRegExp = RegExp(r'^[-*•]\s+(.*)$');

  static String _clean(String line) {
    return line
        .replaceAll('**', '')
        .replaceAll(RegExp(r'^#+\s*'), '')
        .replaceAll(RegExp(r'__'), '')
        .trim();
  }

  static List<_Block> _parse(String raw) {
    final blocks = <_Block>[];
    var inIngredients = false;
    var afterBlank = false;

    for (final rawLine in raw.split('\n')) {
      final line = _clean(rawLine);
      if (line.isEmpty) {
        afterBlank = true;
        continue;
      }
      final separated = afterBlank;
      afterBlank = false;

      if (_titleRegExp.hasMatch(line)) {
        blocks.add(_Block(_Kind.title, line.replaceFirst(_titleRegExp, '')));
        continue;
      }
      final section = _sectionRegExp.firstMatch(line);
      if (section != null) {
        final name = section.group(1)!.toLowerCase();
        inIngredients = name.startsWith('ingr');
        final label = inIngredients ? 'Ingrédients' : 'Étapes';
        blocks.add(_Block(_Kind.section, label));
        continue;
      }
      final step = _stepRegExp.firstMatch(line);
      if (step != null) {
        inIngredients = false;
        blocks.add(
          _Block(_Kind.step, step.group(2)!, int.parse(step.group(1)!)),
        );
        continue;
      }
      final bullet = _bulletRegExp.firstMatch(line);
      if (bullet != null) {
        blocks.add(_Block(_Kind.ingredient, bullet.group(1)!));
        continue;
      }
      final last = blocks.isEmpty ? null : blocks.last;
      if (last != null && last.kind == _Kind.step && !separated) {
        last.text = '${last.text} $line';
      } else if (blocks.isEmpty) {
        blocks.add(_Block(_Kind.title, line));
      } else {
        blocks.add(_Block(_Kind.text, line));
      }
    }
    return blocks;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final blocks = _parse(text);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SelectionArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final block in blocks)
                switch (block.kind) {
                  _Kind.title => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      block.text,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: scheme.primary,
                      ),
                    ),
                  ),
                  _Kind.section => Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 6),
                    child: Text(
                      block.text,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _Kind.ingredient => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 7, right: 10),
                          child: Icon(
                            Icons.circle,
                            size: 6,
                            color: scheme.primary,
                          ),
                        ),
                        Expanded(child: Text(block.text)),
                      ],
                    ),
                  ),
                  _Kind.step => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: scheme.primaryContainer,
                          child: Text(
                            '${block.number}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(block.text)),
                      ],
                    ),
                  ),
                  _Kind.text => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Text(block.text),
                  ),
                },
            ],
          ),
        ),
      ),
    );
  }
}

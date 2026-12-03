import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/models/tracked_product.dart';
import 'package:nutrifood/providers/tracking_provider.dart';
import 'package:provider/provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  static const _green = Color(0xFF038141);
  static const _red = Color(0xFFE63E11);

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final tracking = context.watch<TrackingProvider>();
    final closed = tracking.closed;

    if (closed.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Pas encore de bilan : glisse un produit de la liste vers la '
            'droite (mangé) ou vers la gauche (jeté).',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final wastePercent = (tracking.wasteRate * 100).round();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.check_circle,
                    color: _green,
                    value: tracking.consumedCount,
                    label: 'Mangés à temps',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.delete,
                    color: _red,
                    value: tracking.wastedCount,
                    label: 'Jetés',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Taux de gaspillage : $wastePercent %',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: tracking.wasteRate,
                minHeight: 12,
                color: _red,
                backgroundColor: _green.withValues(alpha: 0.25),
              ),
            ),
            const SizedBox(height: 24),
            Text('Historique', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final product in closed)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  product.status == TrackingStatus.consumed
                      ? Icons.check_circle
                      : Icons.delete,
                  color: product.status == TrackingStatus.consumed
                      ? _green
                      : _red,
                ),
                title: Text(product.name ?? 'Produit inconnu'),
                subtitle: Text(
                  product.closedAt == null
                      ? ''
                      : _formatDate(product.closedAt!),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(color: color),
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}

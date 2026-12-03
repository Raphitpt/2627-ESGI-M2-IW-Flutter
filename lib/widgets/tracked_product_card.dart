import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/providers/tracking_provider.dart';
import 'package:provider/provider.dart';

import '../models/tracked_product.dart';

class TrackedProductCard extends StatelessWidget {
  final TrackedProduct item;

  final VoidCallback onTap;

  const TrackedProductCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  String get _daysText {
    final days = item.daysLeft;
    if (days < 0) {
      final n = -days;
      return 'Périmé depuis $n jour${n > 1 ? 's' : ''}';
    }
    if (days == 0) return "Périme aujourd'hui";
    return 'Dans $days jour${days > 1 ? 's' : ''}';
  }

  Widget _swipeBackground({
    required Color color,
    required IconData icon,
    required String label,
    required Alignment alignment,
  }) {
    return Container(
      color: color,
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white),
          Text(label, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final status = item.expiryStatus;

    return Dismissible(
      key: Key(item.id),
      onDismissed: (direction) {
        final tracking = context.read<TrackingProvider>();
        final messenger = ScaffoldMessenger.of(context);
        final consumed = direction == DismissDirection.startToEnd;

        if (consumed) {
          tracking.consume(item.id);
        } else {
          tracking.waste(item.id);
        }

        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                consumed ? 'Marqué comme mangé' : 'Marqué comme jeté',
              ),
              action: SnackBarAction(
                label: 'Annuler',
                onPressed: () => tracking.reopen(item.id),
              ),
            ),
          );
      },
      background: _swipeBackground(
        color: const Color(0xFF038141),
        icon: Icons.check,
        label: 'Mangé',
        alignment: Alignment.centerLeft,
      ),
      secondaryBackground: _swipeBackground(
        color: const Color(0xFFE63E11),
        icon: Icons.delete,
        label: 'Jeté',
        alignment: Alignment.centerRight,
      ),
      child: ListTile(
        leading: item.imageUrl != null
            ? Image.network(item.imageUrl!, width: 56, fit: BoxFit.cover)
            : const Icon(Icons.fastfood),
        title: Text(item.name ?? 'Produit inconnu'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_daysText),
            const SizedBox(height: 2),
            Row(
              children: [
                Icon(item.location.icon.icon, size: 14),
                const SizedBox(width: 4),
                Text(item.location.label),
              ],
            ),
          ],
        ),
        trailing: Chip(
          label: Text(
            status.label,
            style: const TextStyle(color: Colors.white),
          ),
          backgroundColor: status.color,
          side: BorderSide.none,
        ),
        onTap: onTap,
      ),
    );
  }
}

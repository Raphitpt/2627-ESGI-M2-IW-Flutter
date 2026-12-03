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

  @override
  Widget build(BuildContext context) {
    final status = item.expiryStatus;

    return Dismissible(
      key: Key(item.id),
      onDismissed: (direction) {
        context.read<TrackingProvider>().remove(item.id);
      },
      background: Container(
        color: Colors.red,
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: const [
              Icon(Icons.delete, color: Colors.white),
              Text('Delete', style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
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

import 'package:material_ui/material_ui.dart';

enum ExpiryStatus {
  expired('Périmé', Color(0xFFE63E11)),
  lastDay('Dernier jour', Color(0xFFEE8100)),
  ok('Pas périmé', Color(0xFF038141));

  const ExpiryStatus(this.label, this.color);

  final String label;
  final Color color;
}

enum TrackingStatus { active, consumed, wasted }

enum StorageLocation {
  fridge('Frigo', Icon(Icons.kitchen)),
  freeze('Congélateur', Icon(Icons.ac_unit)),
  closet('Placard', Icon(Icons.shelves));

  const StorageLocation(this.label, this.icon);

  final String label;
  final Icon icon;
}

class TrackedProduct {
  final String id;
  final String code;
  final String? name;
  final String? imageUrl;
  final TrackingStatus status;
  final StorageLocation location;
  final DateTime? closedAt;
  final DateTime expiryDate;

  TrackedProduct({
    required this.id,
    required this.code,
    this.name,
    this.imageUrl,
    required this.status,
    required this.location,
    this.closedAt,
    required this.expiryDate,
  });

  int get daysLeft {
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final expiry = DateTime.utc(
      expiryDate.year,
      expiryDate.month,
      expiryDate.day,
    );
    return expiry.difference(today).inDays;
  }

  ExpiryStatus get expiryStatus {
    return switch (daysLeft) {
      < 0 => ExpiryStatus.expired,
      0 => ExpiryStatus.lastDay,
      _ => ExpiryStatus.ok,
    };
  }
}

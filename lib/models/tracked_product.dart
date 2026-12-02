import 'package:material_ui/material_ui.dart';

enum ExpiryStatus {
  expired('Périmé', Color(0xFFE63E11)),
  lastDay('Dernier jour', Color(0xFFEE8100)),
  ok('Pas périmé', Color(0xFF038141));

  const ExpiryStatus(this.label, this.color);

  final String label;
  final Color color;
}

class TrackedProduct {
  final String id;
  final String code;
  final String? name;
  final String? imageUrl;
  final DateTime expiryDate;

  TrackedProduct({
    required this.id,
    required this.code,
    this.name,
    this.imageUrl,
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

  ExpiryStatus get status {
    return switch (daysLeft) {
      < 0 => ExpiryStatus.expired,
      0 => ExpiryStatus.lastDay,
      _ => ExpiryStatus.ok,
    };
  }
}

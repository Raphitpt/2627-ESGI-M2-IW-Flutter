import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/database/app_database.dart';
import 'package:nutrifood/models/tracked_product.dart';

class TrackingProvider extends ChangeNotifier {
  bool _isLoading = true;

  TrackingProvider(this._db) {
    _subscription = _db.watchTrackedProducts().listen((rows) {
      _items = rows
          .map(
            (row) => TrackedProduct(
              id: row.id,
              code: row.code,
              expiryDate: row.expiryDate,
              name: row.name,
              imageUrl: row.imageUrl,
              status: TrackingStatus.values.byName(row.status),
              location: StorageLocation.values.byName(row.location),
              closedAt: row.closedAt,
            ),
          )
          .toList();
      _isLoading = false;
      debugPrint('liste reçue : ${rows.length} éléments');
      notifyListeners();
    });
  }
  final AppDatabase _db;
  late final StreamSubscription _subscription;
  List<TrackedProduct> _items = [];

  List<TrackedProduct> get items => _items;
  bool get isLoading => _isLoading;

  Future<void> add(TrackedProduct product) => _db.addTrackedProduct(product);
  Future<void> remove(String id) => _db.deleteTrackedProduct(id);

  Future<void> consume(String id) =>
      _db.closeTrackedProduct(id, TrackingStatus.consumed);

  Future<void> waste(String id) =>
      _db.closeTrackedProduct(id, TrackingStatus.wasted);

  Future<void> reopen(String id) => _db.reopenTrackedProduct(id);

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

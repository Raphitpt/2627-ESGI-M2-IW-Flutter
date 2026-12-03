import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nutrifood/database/app_database.dart';
import 'package:nutrifood/models/tracked_product.dart';

class TrackingProvider extends ChangeNotifier {
  bool _isLoading = true;

  TrackingProvider(this._db) {
    _subscription = _db.watchTrackedProducts().listen((rows) {
      _items = rows.map(_fromRow).toList();
      _isLoading = false;
      notifyListeners();
    });
    _closedSubscription = _db.watchClosedProducts().listen((rows) {
      _closed = rows.map(_fromRow).toList();
      notifyListeners();
    });
  }

  final AppDatabase _db;
  late final StreamSubscription _subscription;
  late final StreamSubscription _closedSubscription;
  List<TrackedProduct> _items = [];
  List<TrackedProduct> _closed = [];

  static TrackedProduct _fromRow(TrackedProductRow row) => TrackedProduct(
    id: row.id,
    code: row.code,
    expiryDate: row.expiryDate,
    name: row.name,
    imageUrl: row.imageUrl,
    status: TrackingStatus.values.byName(row.status),
    location: StorageLocation.values.byName(row.location),
    closedAt: row.closedAt,
  );

  List<TrackedProduct> get closed => _closed;

  int get consumedCount =>
      _closed.where((p) => p.status == TrackingStatus.consumed).length;

  int get wastedCount =>
      _closed.where((p) => p.status == TrackingStatus.wasted).length;

  double get wasteRate {
    final total = consumedCount + wastedCount;
    return total == 0 ? 0 : wastedCount / total;
  }

  List<TrackedProduct> get items => _items;
  bool get isLoading => _isLoading;

  Future<void> add(TrackedProduct product) => _db.addTrackedProduct(product);
  Future<void> remove(String id) => _db.deleteTrackedProduct(id);

  Future<void> consume(String id) => _close(id, TrackingStatus.consumed);

  Future<void> waste(String id) => _close(id, TrackingStatus.wasted);

  /// Le `Dismissible` doit disparaître de l'arbre dès le glissement : on
  /// retire donc le produit de la liste tout de suite, sans attendre que la
  /// base de données renvoie la nouvelle liste.
  Future<void> _close(String id, TrackingStatus status) {
    _items = _items.where((p) => p.id != id).toList();
    notifyListeners();
    return _db.closeTrackedProduct(id, status);
  }

  Future<void> reopen(String id) => _db.reopenTrackedProduct(id);

  @override
  void dispose() {
    _subscription.cancel();
    _closedSubscription.cancel();
    super.dispose();
  }
}

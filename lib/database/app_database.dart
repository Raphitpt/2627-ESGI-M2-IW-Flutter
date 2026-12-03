import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:nutrifood/database/tables/tracked_products.dart';
import 'package:nutrifood/models/tracked_product.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [TrackedProducts])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'nutrifood',
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(trackedProducts, trackedProducts.status);
        await m.addColumn(trackedProducts, trackedProducts.closedAt);
      }
      if (from < 3) {
        await m.addColumn(trackedProducts, trackedProducts.location);
      }
    },
  );

  Stream<List<TrackedProductRow>> watchTrackedProducts() {
    return (select(trackedProducts)
          ..where((p) => p.status.equals(TrackingStatus.active.name))
          ..orderBy([(p) => OrderingTerm.asc(p.expiryDate)]))
        .watch();
  }

  Stream<List<TrackedProductRow>> watchClosedProducts() {
    return (select(trackedProducts)
          ..where((p) => p.status.equals(TrackingStatus.active.name).not())
          ..orderBy([
            (p) =>
                OrderingTerm(expression: p.closedAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<int> closeTrackedProduct(String id, TrackingStatus status) {
    return (update(trackedProducts)..where((p) => p.id.equals(id))).write(
      TrackedProductsCompanion(
        status: Value(status.name),
        closedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> reopenTrackedProduct(String id) {
    return (update(trackedProducts)..where((p) => p.id.equals(id))).write(
      TrackedProductsCompanion(
        status: Value(TrackingStatus.active.name),
        closedAt: const Value(null),
      ),
    );
  }

  Future<void> addTrackedProduct(TrackedProduct product) {
    return into(trackedProducts).insert(
      TrackedProductsCompanion.insert(
        id: product.id,
        code: product.code,
        expiryDate: product.expiryDate,
        name: Value(product.name),
        imageUrl: Value(product.imageUrl),
        status: Value(product.status.name),
        location: Value(product.location.name),
      ),
    );
  }

  Future<int> deleteTrackedProduct(String id) {
    return (delete(trackedProducts)..where((p) => p.id.equals(id))).go();
  }
}

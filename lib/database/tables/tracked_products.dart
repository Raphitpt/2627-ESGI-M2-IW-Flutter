import 'package:drift/drift.dart';

@DataClassName('TrackedProductRow')
class TrackedProducts extends Table {
  TextColumn get id => text()();
  TextColumn get code => text()();
  TextColumn get name => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))();

  TextColumn get location => text().withDefault(const Constant('closet'))();

  DateTimeColumn get closedAt => dateTime().nullable()();
  DateTimeColumn get expiryDate => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

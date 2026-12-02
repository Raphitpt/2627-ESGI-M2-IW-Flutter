import 'package:drift/drift.dart';

@DataClassName('TrackedProductRow')
class TrackedProducts extends Table {
  TextColumn get id => text()();
  TextColumn get code => text()();
  TextColumn get name => text().nullable()();
  TextColumn get imageUrl => text().nullable()();

  DateTimeColumn get expiryDate => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

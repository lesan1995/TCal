import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'tcal_database.g.dart';

class Events extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get note => text().nullable()();
  TextColumn get color => text().nullable()();
  TextColumn get calendarType => text()();
  BoolColumn get allDay => boolean()();
  IntColumn get solarDateKey => integer().nullable()();
  IntColumn get lunarYear => integer().nullable()();
  IntColumn get lunarMonth => integer().nullable()();
  IntColumn get lunarDay => integer().nullable()();
  BoolColumn get lunarIsLeapMonth => boolean().nullable()();
  TextColumn get recurrenceFrequency => text()();
  IntColumn get createdAtUtcMillis => integer()();
  IntColumn get updatedAtUtcMillis => integer()();
  IntColumn get deletedAtUtcMillis => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class NotificationReconcileOutbox extends Table {
  TextColumn get id => text()();
  TextColumn get reason => text()();
  IntColumn get requestedAtUtcMillis => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Events, NotificationReconcileOutbox])
class TCalDatabase extends _$TCalDatabase {
  TCalDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'tcal'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) await migrator.createTable(notificationReconcileOutbox);
    },
  );
}

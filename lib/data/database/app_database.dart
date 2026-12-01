import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Local Drift database — the single source of truth of the app.
///
/// Schema rules (see CLAUDE.md): UUID primary keys, `createdAt`/`updatedAt`/
/// `deletedAt` on every table, soft delete only. Each schema change bumps
/// [schemaVersion] and needs a migration plus a migration test.
@DriftDatabase(tables: [])
class AppDatabase extends _$AppDatabase {
  /// Creates the database. Pass an [executor] in tests
  /// (e.g. `NativeDatabase.memory()`); production uses the on-device file.
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() => driftDatabase(name: 'sprouty');
}

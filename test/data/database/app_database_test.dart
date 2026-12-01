import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sprouty/data/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('opens an in-memory database at the current schema version', () async {
    final result = await db.customSelect('PRAGMA user_version').getSingle();
    expect(result.read<int>('user_version'), db.schemaVersion);
  });
}

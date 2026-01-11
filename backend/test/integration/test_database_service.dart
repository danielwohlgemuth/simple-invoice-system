import 'dart:io';
import 'package:mysql1/mysql1.dart';
import 'package:backend/services/database.dart';

class IntegrationTestDatabaseService extends DatabaseService {
  bool _migrationsRun = false;

  Future<void> loadTestData() async {
    final conn = await connect();
    try {
      final sqlFile = File('test/integration/fixtures/test_data.sql');
      final sqlContent = await sqlFile.readAsString();

      final statements = sqlContent
          .split(';')
          .where((s) => s.trim().isNotEmpty);

      for (final statement in statements) {
        await conn.query(statement.trim());
      }
    } finally {
      await conn.close();
    }
  }

  Future<void> cleanupTestData() async {
    final conn = await connect();
    try {
      await conn.query('DELETE FROM invoice');
      await conn.query('DELETE FROM user');
    } finally {
      await conn.close();
    }
  }

  @override
  Future<void> runMigrations() async {
    if (_migrationsRun) return;

    await super.runMigrations();
    _migrationsRun = true;
  }

  Future<T> withTransaction<T>(
    Future<T> Function(TransactionContext) operation,
  ) async {
    final conn = await connect();
    try {
      final result = await conn.transaction(operation);
      return result!;
    } finally {
      await conn.close();
    }
  }
}

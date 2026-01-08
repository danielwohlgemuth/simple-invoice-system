import 'dart:io';
import 'package:mysql1/mysql1.dart';

class DatabaseService {
  Future<MySqlConnection> connect() async {
    var settings = ConnectionSettings(
      host: Platform.environment['DATABASE_HOST'] ?? 'localhost',
      port: int.parse(Platform.environment['DATABASE_PORT'] ?? '3306'),
      user: Platform.environment['DATABASE_USER'] ?? 'user',
      password: Platform.environment['DATABASE_PASSWORD'] ?? 'password',
      db: Platform.environment['DATABASE_NAME'] ?? 'invoice',
    );
    var conn = await MySqlConnection.connect(settings);
    return conn;
  }

  Future<void> runMigrations() async {
    final conn = await connect();
    final sql =
        'CREATE TABLE IF NOT EXISTS schema_migration ('
        '  version VARCHAR(255) PRIMARY KEY,'
        '  applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP'
        ')';
    await conn.query(sql);

    final migrations = await conn.query(
      'SELECT version FROM schema_migration',
    );
    final Set<String> migrationsSet = migrations
        .map((migration) => migration['version'] as String)
        .toSet();

    await conn.transaction((ctx) async {
      final migrationFiles = await Directory('migrations').list().toList();
      for (final migrationFile in migrationFiles) {
        final version = migrationFile.path.split('/').last;
        if (!migrationsSet.contains(version)) {
          final migrationContent = await File(
            migrationFile.path,
          ).readAsString();
          // Split the migration content on semicolons following by a newline or end of line into SQL statements
          final sqls = migrationContent.split(RegExp(r';\n\n'));
          for (final sql in sqls) {
            if (sql.trim().isNotEmpty) {
              print('Migration SQL: $sql');
              await ctx.query(sql);
            }
          }

          await ctx.query(
            'INSERT INTO schema_migration (version) VALUES (?)',
            [version],
          );
        }
      }
    });
  }
}

import 'dart:io';
import 'package:mysql1/mysql1.dart';

class DatabaseService {
  Future<MySqlConnection> connect() async {
    var settings = ConnectionSettings(
      host: 'localhost',
      port: 3306,
      user: 'user',
      password: 'password',
      db: 'invoice',
    );
    var conn = await MySqlConnection.connect(settings);
    return conn;
  }

  Future<void> runMigrations() async {
    final conn = await connect();
    final sql =
        'CREATE TABLE IF NOT EXISTS schema_migrations ('
        '  version VARCHAR(255) PRIMARY KEY,'
        '  applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP'
        ')';
    await conn.query(sql);

    final migrations = await conn.query(
      'SELECT version FROM schema_migrations',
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
          final sqls = migrationContent.split(RegExp(r';\s*\n|;\s*$'));
          for (final sql in sqls) {
            if (sql.trim().isNotEmpty) {
              await ctx.query(sql);
            }
          }

          await ctx.query(
            'INSERT INTO schema_migrations (version) VALUES (?)',
            [version],
          );
        }
      }
    });
  }
}

#!/usr/bin/env dart

import 'dart:io';
import 'package:mysql1/mysql1.dart';
import 'package:cryptography/cryptography.dart';

class PasswordMigrationScript {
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

  Future<String> encryptPassword(String password) async {
    final algorithm = Argon2id(
      parallelism: 1,
      memory: 19000,
      iterations: 2,
      hashLength: 32,
    );

    final passwordBytes = password.codeUnits;
    final newSecretKey = await algorithm.deriveKey(
      secretKey: SecretKey(passwordBytes),
      nonce: [],
    );
    final encryptedPassword = await newSecretKey.extractBytes();
    final encryptedPasswordHex = encryptedPassword
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();

    return encryptedPasswordHex;
  }

  Future<void> migratePasswords() async {
    print('Starting password migration...');

    final conn = await connect();

    try {
      final results = await conn.query(
        'SELECT user_id, password FROM user WHERE password IS NOT NULL',
      );

      if (results.isEmpty) {
        print('No passwords to migrate.');
        return;
      }

      print(
        'Found ${results.length} users with plain text passwords to migrate.',
      );

      await conn.transaction((ctx) async {
        for (final row in results) {
          final userId = row['user_id'];
          final plainPassword = row['password'] as String;

          final encryptedPassword = await encryptPassword(plainPassword);

          await ctx.query(
            'UPDATE user SET encrypted_password = ?, password = NULL WHERE user_id = ?',
            [encryptedPassword, userId],
          );

          print('Migrated password for user ID: $userId');
        }
      });

      print('Password migration completed successfully.');
    } catch (e) {
      print('Error during migration: $e');
      rethrow;
    } finally {
      await conn.close();
    }
  }
}

void main() async {
  final script = PasswordMigrationScript();
  await script.migratePasswords();
}

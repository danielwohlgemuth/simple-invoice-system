import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import 'package:backend/endpoints/auth.dart';
import 'test_database_service.dart';

void main() {
  group('Auth Integration Tests', () {
    late IntegrationTestDatabaseService databaseService;
    late AuthEndpoint authEndpoint;

    setUpAll(() async {
      databaseService = IntegrationTestDatabaseService();
      await databaseService.runMigrations();
      await databaseService.loadTestData();
      authEndpoint = AuthEndpoint(databaseService: databaseService);
    });

    tearDownAll(() async {
      await databaseService.cleanupTestData();
    });

    group('login endpoint', () {
      test('returns success response for valid credentials', () async {
        final request = Request(
          'POST',
          Uri.parse('http://localhost/auth/login'),
          body: jsonEncode({
            'email': 'test@example.com',
            'password': 'password123',
          }),
          headers: {'content-type': 'application/json'},
        );

        final response = await authEndpoint.login(request);

        expect(response.statusCode, 200);
        expect(response.headers['content-type'], 'application/json');

        final responseBody = jsonDecode(await response.readAsString());
        expect(responseBody['success'], true);
        expect(responseBody['token'], isNotEmpty);
        expect(responseBody['token'], isA<String>());
      });

      test('returns unauthorized response for invalid password', () async {
        final request = Request(
          'POST',
          Uri.parse('http://localhost/auth/login'),
          body: jsonEncode({
            'email': 'test@example.com',
            'password': 'wrongpassword',
          }),
          headers: {'content-type': 'application/json'},
        );

        final response = await authEndpoint.login(request);

        expect(response.statusCode, 401);
        expect(response.headers['content-type'], 'application/json');

        final responseBody = jsonDecode(await response.readAsString());
        expect(responseBody['success'], false);
        expect(responseBody['message'], 'Invalid credentials');
      });

      test('returns error response for malformed JSON', () async {
        final request = Request(
          'POST',
          Uri.parse('http://localhost/auth/login'),
          body: 'invalid json',
          headers: {'content-type': 'application/json'},
        );

        expect(
          () async => await authEndpoint.login(request),
          throwsA(isA<Exception>()),
        );
      });
    });
  });
}

import 'dart:convert';

import 'package:mysql1/mysql1.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import 'package:backend/data/auth.dart';
import 'package:backend/endpoints/auth.dart';
import 'package:backend/services/database.dart';

class MockDatabaseService implements DatabaseService {
  final bool shouldAuthenticate;
  int _connectCallCount = 0;

  MockDatabaseService({this.shouldAuthenticate = false});

  int get connectCallCount => _connectCallCount;

  @override
  Future<MySqlConnection> connect() async {
    _connectCallCount++;
    return MockConnection(shouldAuthenticate);
  }

  @override
  Future<void> runMigrations() async {
    // Mock implementation - no-op for tests
  }
}

class MockConnection implements MySqlConnection {
  final bool shouldAuthenticate;

  MockConnection(this.shouldAuthenticate);

  @override
  Future<Results> query(String sql, [List<Object?>? values]) async {
    return MockResults(shouldAuthenticate);
  }

  @override
  Future<void> close() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => Future.value();
}

class MockResults implements Results {
  final bool shouldAuthenticate;

  MockResults(this.shouldAuthenticate);

  @override
  bool get isNotEmpty => shouldAuthenticate;

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  group('AuthEndpoint', () {
    late AuthEndpoint authEndpoint;
    late MockDatabaseService mockDatabaseService;

    setUp(() {
      mockDatabaseService = MockDatabaseService();
      authEndpoint = AuthEndpoint(databaseService: mockDatabaseService);
    });

    test('login with valid credentials returns success response', () async {
      mockDatabaseService = MockDatabaseService(shouldAuthenticate: true);
      authEndpoint = AuthEndpoint(databaseService: mockDatabaseService);

      final loginRequest = LoginRequest(
        email: 'test@example.com',
        password: 'password123',
      );
      final request = Request(
        'POST',
        Uri.parse('http://localhost/login'),
        body: jsonEncode({
          'email': loginRequest.email,
          'password': loginRequest.password,
        }),
        headers: {'content-type': 'application/json'},
      );

      final response = await authEndpoint.login(request);

      expect(response.statusCode, 200);
      expect(response.headers['content-type'], 'application/json');

      final responseBody = jsonDecode(await response.readAsString());
      expect(responseBody['success'], true);
      expect(responseBody['token'], 'token');
      expect(mockDatabaseService.connectCallCount, 1);
    });

    test('login with invalid credentials returns unauthorized response', () async {
      mockDatabaseService = MockDatabaseService(shouldAuthenticate: false);
      authEndpoint = AuthEndpoint(databaseService: mockDatabaseService);

      final loginRequest = LoginRequest(
        email: 'invalid@example.com',
        password: 'wrongpassword',
      );
      final request = Request(
        'POST',
        Uri.parse('http://localhost/login'),
        body: jsonEncode({
          'email': loginRequest.email,
          'password': loginRequest.password,
        }),
        headers: {'content-type': 'application/json'},
      );

      final response = await authEndpoint.login(request);

      expect(response.statusCode, 401);
      expect(response.headers['content-type'], 'application/json');

      final responseBody = jsonDecode(await response.readAsString());
      expect(responseBody['success'], false);
      expect(responseBody['message'], 'Invalid credentials');
      expect(mockDatabaseService.connectCallCount, 1);
    });

    test('login with malformed JSON returns error', () async {
      final request = Request(
        'POST',
        Uri.parse('http://localhost/login'),
        body: 'invalid json',
        headers: {'content-type': 'application/json'},
      );

      expect(() async => await authEndpoint.login(request), throwsA(isA<Exception>()));
    });
  });
}

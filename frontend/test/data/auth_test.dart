import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/auth.dart';

void main() {
  group('LoginRequest', () {
    test('creates LoginRequest with required fields', () {
      final request = LoginRequest(
        email: 'test@example.com',
        password: 'password123',
      );

      expect(request.email, 'test@example.com');
      expect(request.password, 'password123');
    });

    test('toString returns valid JSON', () {
      final request = LoginRequest(
        email: 'test@example.com',
        password: 'password123',
      );
      const expectedJson =
          '{"email":"test@example.com","password":"password123"}';

      expect(request.toString(), expectedJson);
    });
  });

  group('LoginResponse', () {
    test('creates LoginResponse with default values', () {
      final response = LoginResponse();

      expect(response.token, '');
      expect(response.success, false);
      expect(response.message, '');
    });

    test('creates LoginResponse with custom values', () {
      final response = LoginResponse(
        token: 'abc123',
        success: true,
        message: 'Login successful',
      );

      expect(response.token, 'abc123');
      expect(response.success, true);
      expect(response.message, 'Login successful');
    });

    test('fromJsonString parses valid JSON', () {
      const json =
          '{"token":"abc123","success":true,"message":"Login successful"}';
      final response = LoginResponse.fromJsonString(json);

      expect(response.token, 'abc123');
      expect(response.success, true);
      expect(response.message, 'Login successful');
    });

    test('fromJsonString handles invalid JSON', () {
      const json = 'invalid json';
      final response = LoginResponse.fromJsonString(json);

      expect(response.token, '');
      expect(response.success, false);
      expect(response.message, 'Invalid JSON');
    });
  });
}

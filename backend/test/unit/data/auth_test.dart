import 'dart:convert';

import 'package:test/test.dart';
import 'package:backend/data/auth.dart';
import 'package:backend/data/json_exception.dart';

void main() {
  group('LoginRequest', () {
    group('fromJsonString', () {
      test('creates LoginRequest from valid JSON', () {
        final json = '{"email": "test@example.com", "password": "password123"}';
        final request = LoginRequest.fromJsonString(json);

        expect(request.email, 'test@example.com');
        expect(request.password, 'password123');
      });

      test('throws JsonException for non-JSON string', () {
        expect(
          () => LoginRequest.fromJsonString('not json'),
          throwsA(isA<JsonException>()),
        );
      });
    });

    group('constructor', () {
      test('creates LoginRequest with required fields', () {
        const email = 'test@example.com';
        const password = 'password123';

        final request = LoginRequest(email: email, password: password);

        expect(request.email, email);
        expect(request.password, password);
      });
    });
  });

  group('LoginResponse', () {
    group('constructor', () {
      test('creates LoginResponse with default values', () {
        final response = LoginResponse();

        expect(response.token, '');
        expect(response.success, false);
        expect(response.message, '');
      });

      test('creates LoginResponse with custom values', () {
        const token = 'jwt-token-123';
        const success = true;
        const message = 'Login successful';

        final response = LoginResponse(
          token: token,
          success: success,
          message: message,
        );

        expect(response.token, token);
        expect(response.success, success);
        expect(response.message, message);
      });
    });

    group('toString', () {
      test('returns valid JSON string with all fields', () {
        const token = 'jwt-token-123';
        const success = true;
        const message = 'Login successful';

        final response = LoginResponse(
          token: token,
          success: success,
          message: message,
        );

        final result = response.toString();
        final decoded = jsonDecode(result) as Map<String, dynamic>;

        expect(decoded['token'], token);
        expect(decoded['success'], success);
        expect(decoded['message'], message);
      });

      test('returns valid JSON string with default values', () {
        final response = LoginResponse();

        final result = response.toString();
        final decoded = jsonDecode(result) as Map<String, dynamic>;

        expect(decoded['token'], '');
        expect(decoded['success'], false);
        expect(decoded['message'], '');
      });
    });
  });
}

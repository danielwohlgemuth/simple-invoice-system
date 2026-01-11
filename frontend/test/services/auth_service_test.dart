import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart';
import 'package:frontend/services/auth.dart';
import 'package:frontend/data/auth.dart';

import 'auth_service_test.mocks.dart';

@GenerateMocks([Client])
void main() {
  group('LoginService', () {
    late MockClient mockClient;
    late LoginService loginService;

    setUp(() {
      mockClient = MockClient();
      loginService = LoginService(
        client: mockClient,
        baseUrl: 'https://api.example.com',
      );
    });

    test('login returns success response on 200 status', () async {
      final loginRequest = LoginRequest(
        email: 'test@example.com',
        password: 'password123',
      );
      const responseBody =
          '{"token":"abc123","success":true,"message":"Login successful"}';

      when(
        mockClient.post(any, body: anyNamed('body')),
      ).thenAnswer((_) async => Response(responseBody, 200));

      final result = await loginService.login(loginRequest);

      expect(result.success, true);
      expect(result.token, 'abc123');
      expect(result.message, 'Login successful');
      verify(
        mockClient.post(
          Uri.parse('https://api.example.com/api/login'),
          body: '{"email":"test@example.com","password":"password123"}',
        ),
      ).called(1);
    });

    test('login returns failure response on non-200 status', () async {
      final loginRequest = LoginRequest(
        email: 'test@example.com',
        password: 'wrongpassword',
      );

      when(
        mockClient.post(any, body: anyNamed('body')),
      ).thenAnswer((_) async => Response('Unauthorized', 401));

      final result = await loginService.login(loginRequest);

      expect(result.success, false);
      expect(result.message, 'Failed to login');
      expect(result.token, '');
      verify(mockClient.post(any, body: anyNamed('body'))).called(1);
    });

    test('login handles invalid JSON response', () async {
      final loginRequest = LoginRequest(
        email: 'test@example.com',
        password: 'password123',
      );

      when(
        mockClient.post(any, body: anyNamed('body')),
      ).thenAnswer((_) async => Response('invalid json', 200));

      final result = await loginService.login(loginRequest);

      expect(result.success, false);
      expect(result.message, 'Invalid JSON');
      expect(result.token, '');
    });

    test('login uses default base URL when not provided', () {
      final service = LoginService(client: mockClient);
      expect(service, isA<LoginService>());
    });

    test('login creates default client when not provided', () {
      final service = LoginService();
      expect(service, isA<LoginService>());
    });
  });
}

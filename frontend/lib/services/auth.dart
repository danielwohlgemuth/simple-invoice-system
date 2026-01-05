import '../data/auth.dart';
import 'dart:convert';
import 'package:http/http.dart';

abstract class LoginServiceInterface {
  Future<LoginResponse> login(LoginRequest loginRequest);
}

class LoginService implements LoginServiceInterface {
  final Client _client;
  final String _baseUrl;

  LoginService({Client? client, String baseUrl = ''})
      : _client = client ?? Client(),
        _baseUrl = baseUrl;

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/api/login'),
      body: jsonEncode({
        'email': loginRequest.email,
        'password': loginRequest.password,
      }),
    );
    if (response.statusCode != 200) {
      return LoginResponse(success: false, message: 'Failed to login');
    }
    return LoginResponse.fromJsonString(response.body);
  }
}

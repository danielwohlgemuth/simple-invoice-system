import '../data/auth.dart';
import 'dart:convert';
import 'package:http/http.dart';

abstract class SignupServiceInterface {
  Future<SignupResponse> signup(SignupRequest signupRequest);
}

class SignupService implements SignupServiceInterface {
  final Client _client;
  final String _baseUrl;

  SignupService({Client? client, String baseUrl = ''})
    : _client = client ?? Client(),
      _baseUrl = baseUrl;

  @override
  Future<SignupResponse> signup(SignupRequest signupRequest) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/api/signup'),
      body: jsonEncode({
        'email': signupRequest.email,
        'password': signupRequest.password,
      }),
    );
    if (response.statusCode != 200) {
      final errorData = jsonDecode(response.body);
      return SignupResponse(
        success: false,
        message: errorData['message'] ?? 'Signup failed',
      );
    }
    return SignupResponse.fromJsonString(response.body);
  }
}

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
      final errorData = jsonDecode(response.body);
      return LoginResponse(
        success: false,
        message: errorData['message'] ?? 'Login failed',
      );
    }
    return LoginResponse.fromJsonString(response.body);
  }
}

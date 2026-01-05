import '../data/auth.dart';
import 'dart:convert';
import 'package:http/http.dart';

final client = Client();

class LoginService {
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    final response = await client.post(
      Uri.parse('/api/login'),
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

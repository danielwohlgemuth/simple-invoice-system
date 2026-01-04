import 'dart:convert';

import 'package:http/http.dart';
import 'package:frontend/data/auth.dart';

final client = Client();

class LoginService {
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    final response = await client.post(
      Uri.parse('/api/login'),
      body: jsonEncode({'email': loginRequest.email, 'password': loginRequest.password}),
    );
    return LoginResponse.fromJsonString(response.body);
  }
}

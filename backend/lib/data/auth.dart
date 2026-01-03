import 'dart:convert';

import 'package:backend/data/base_response.dart';
import 'package:backend/data/json_exception.dart';

class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  factory LoginRequest.fromJsonString(String json) {
    try {
      Map<String, dynamic> jsonMap = jsonDecode(json);
      return LoginRequest(
        email: jsonMap['email'] as String,
        password: jsonMap['password'] as String,
      );
    } catch (e) {
      throw JsonException('Invalid JSON');
    }
  }
}

class LoginResponse extends BaseResponse {
  final String token;

  LoginResponse({this.token = '', super.success = false, super.message = ''});

  @override
  String toString() {
    return jsonEncode({
      'token': token,
      'success': success,
      'message': message,
    });
  }
}
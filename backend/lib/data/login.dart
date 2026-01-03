import 'dart:convert';

import 'package:backend/data/base_response.dart';

class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  factory LoginRequest.fromJson(Map<String, dynamic> json) {
    return LoginRequest(
      email: json['email'] as String,
      password: json['password'] as String,
    );
  }
}

class LoginResponse extends BaseResponse {
  final String token;

  LoginResponse({this.token = '', super.success = false, super.message = ''});

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'success': success,
      'message': message,
    };
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:frontend/data/base_response.dart';

class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  @override
  String toString() {
    return jsonEncode({
      'email': email,
      'password': password,
    });
  }
}

class LoginResponse extends BaseResponse {
  final String token;

  LoginResponse({this.token = '', super.success = false, super.message = ''});

  factory LoginResponse.fromJsonString(String json) {
    try {
      Map<String, dynamic> jsonMap = jsonDecode(json);
      return LoginResponse(
        token: jsonMap['token'] as String,
        success: jsonMap['success'] as bool,
        message: jsonMap['message'] as String,
      );
    } catch (e, s) {
      debugPrint('LoginResponse.fromJsonString error: $e $s');
      return LoginResponse(
        message: 'Invalid JSON',
      );
    }
  }
}
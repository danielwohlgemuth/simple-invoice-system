import '../data/base_response.dart';
import '../data/json_exception.dart';
import 'dart:convert';

class SignupRequest {
  final String email;
  final String password;

  SignupRequest({required this.email, required this.password});

  factory SignupRequest.fromJsonString(String json) {
    try {
      Map<String, dynamic> jsonMap = jsonDecode(json);
      return SignupRequest(
        email: jsonMap['email'] as String,
        password: jsonMap['password'] as String,
      );
    } catch (e) {
      throw JsonException('Invalid JSON');
    }
  }
}

class SignupResponse extends BaseResponse {
  final String token;

  SignupResponse({this.token = '', super.success = false, super.message = ''});

  @override
  String toString() {
    return jsonEncode({'token': token, 'success': success, 'message': message});
  }
}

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
    return jsonEncode({'token': token, 'success': success, 'message': message});
  }
}

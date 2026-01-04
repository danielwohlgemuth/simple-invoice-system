import 'dart:convert';

class BaseResponse {
  final bool success;
  final String message;

  BaseResponse({this.success = false, this.message = ''});

  @override
  String toString() {
    return jsonEncode({
      'success': success,
      'message': message,
    });
  }
}
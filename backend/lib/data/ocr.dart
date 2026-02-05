import 'base_response.dart';
import 'json_exception.dart';
import 'dart:convert';

class ExtractRucRequest {
  final String image;

  ExtractRucRequest({required this.image});

  factory ExtractRucRequest.fromJsonString(String json) {
    try {
      Map<String, dynamic> jsonMap = jsonDecode(json);
      return ExtractRucRequest(
        image: jsonMap['image'] as String,
      );
    } catch (e) {
      throw JsonException('Invalid JSON');
    }
  }
}

class ExtractRucResponse extends BaseResponse {
  final String? ruc;

  ExtractRucResponse({
    this.ruc,
    super.success = false,
    super.message = '',
  });

  @override
  String toString() {
    return jsonEncode({
      'ruc': ruc,
      'success': success,
      'message': message,
    });
  }
}

import 'base_response.dart';
import 'dart:convert';
import 'package:flutter/material.dart';

class ExtractRucRequest {
  final String image;

  ExtractRucRequest({required this.image});

  String toJson() {
    return jsonEncode({
      'image': image,
    });
  }
}

class ExtractRucResponse extends BaseResponse {
  final String? ruc;

  ExtractRucResponse({
    this.ruc,
    super.success = false,
    super.message = '',
  });

  factory ExtractRucResponse.fromJsonString(String json) {
    try {
      Map<String, dynamic> jsonMap = jsonDecode(json);
      return ExtractRucResponse(
        ruc: jsonMap['ruc'] as String?,
        success: jsonMap['success'] as bool,
        message: jsonMap['message'] as String,
      );
    } catch (e, s) {
      debugPrint('ExtractRucResponse.fromJsonString error: $e $s');
      return ExtractRucResponse(message: 'Invalid JSON');
    }
  }
}

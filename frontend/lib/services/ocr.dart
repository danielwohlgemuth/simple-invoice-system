import '../data/ocr.dart';
import 'package:http/http.dart';
import 'dart:convert';

abstract class OcrServiceInterface {
  Future<ExtractRucResponse> extractRuc(ExtractRucRequest request);
}

class OcrService implements OcrServiceInterface {
  final Client _client;
  final String _baseUrl;

  OcrService({Client? client, String baseUrl = ''})
    : _client = client ?? Client(),
      _baseUrl = baseUrl;

  @override
  Future<ExtractRucResponse> extractRuc(ExtractRucRequest request) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/api/extract-ruc'),
      headers: {'Content-Type': 'application/json'},
      body: request.toJson(),
    );
    if (response.statusCode != 200) {
      final errorData = jsonDecode(response.body);
      return ExtractRucResponse(
        success: false,
        message: errorData['message'] ?? 'Failed to extract RUC',
      );
    }
    return ExtractRucResponse.fromJsonString(response.body);
  }
}

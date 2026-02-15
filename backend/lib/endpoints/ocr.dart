import '../data/ocr.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

class OcrEndpoint {
  Router get router {
    final router = Router();

    router.post('/extract-ruc', extractRuc);

    return router;
  }

  Future<Response> extractRuc(Request request) async {
    final body = await request.readAsString();
    final extractRequest = ExtractRucRequest.fromJsonString(body);

    if (extractRequest.image.isEmpty) {
      final response = ExtractRucResponse(
        message: 'No image data found in request',
      );
      return Response(
        400,
        body: response.toString(),
        headers: {'Content-Type': 'application/json'},
      );
    }

    final ruc = await _callLlmForRucExtraction(extractRequest.image);

    if (ruc == null) {
      final response = ExtractRucResponse(
        message: 'Failed to extract RUC from image',
      );
      return Response(
        500,
        body: response.toString(),
        headers: {'Content-Type': 'application/json'},
      );
    }

    final response = ExtractRucResponse(ruc: ruc, success: true);

    return Response.ok(
      response.toString(),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<String?> _callLlmForRucExtraction(String imageData) async {
    try {
      final response = await http.post(
        Uri.parse('http://localhost:11434/api/generate'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'model': 'qwen3-vl:4b',
          'stream': false,
          'prompt':
              'Extract the company RUC from the header section of this invoice. Look specifically for R.U.C. in the top portion of the document where the company name and address are located. If no invoice is detected or no RUC could confidently be identified, return an empty string. The company RUC appears near company details. Do NOT extract the client RUC which appears lower in the document under client information. Respond using JSON',
          'images': [imageData],
          'format': {
            'type': 'object',
            'properties': {
              'ruc': {'type': 'string'},
            },
            'required': ['ruc'],
          },
        }),
      );

      if (response.statusCode == 200) {
        print('LLM API response: ${response.body}');
        final responseData = jsonDecode(response.body);
        final thinkingJson = jsonDecode(responseData['thinking']);
        final ruc = thinkingJson['ruc'];

        return ruc?.toString();
      } else {
        print('LLM API error: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error calling LLM: $e');
      return null;
    }
  }
}

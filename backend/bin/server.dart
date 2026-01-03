import 'dart:io';

import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:backend/endpoints/api.dart';
import 'package:backend/data/base_response.dart';
import 'package:backend/data/json_exception.dart';

final _router = Router()
  ..mount('/api', Api().router.call);

void main(List<String> args) async {
  final ip = InternetAddress.anyIPv4;

  final handler = Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(createMiddleware(errorHandler: (Object error, StackTrace stackTrace) async {
        if (error is JsonException) {
          print('Exception: $error');
          print('Stack trace: $stackTrace');
          final response = BaseResponse(message: 'Invalid JSON');
          return Response.badRequest(body: response.toString(), headers: {'Content-Type': 'application/json'});
        } else {
          throw error;
        }
      }))
      .addHandler(_router.call);

  final port = int.parse(Platform.environment['PORT'] ?? '8080');
  final server = await serve(handler, ip, port);
  print('Server listening on port ${server.port}');
}

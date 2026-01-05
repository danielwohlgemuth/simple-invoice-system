import 'dart:io';

import 'package:backend/endpoints/api.dart';
import 'package:backend/middlewares/error_handler.dart';
import 'package:backend/services/database.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf/shelf_io.dart';
import 'package:shelf/shelf.dart';

final _router = Router()
  ..mount('/api', Api().router.call);

void main(List<String> args) async {
  final dbService = DatabaseService();
  await dbService.runMigrations();

  final handler = Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(errorHandlerMiddleware())
      .addHandler(_router.call);

  final ip = InternetAddress.anyIPv4;
  final port = int.parse(Platform.environment['PORT'] ?? '8080');
  final server = await serve(handler, ip, port);
  print('Server listening on port ${server.port}');
}

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:backend/endpoints/auth.dart';
import 'package:backend/endpoints/invoices.dart';

class Api {
  Router get router {
    final router = Router();

    router.mount('/', Auth().router.call);
    router.mount('/', Invoices().router.call);

    return router;
  }
}
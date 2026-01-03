import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:backend/login_service.dart';
import 'package:backend/invoice_service.dart';

class Api {
  Router get router {
    final router = Router();

    router.mount('/login/', LoginService().router.call);
    router.mount('/invoices/', InvoiceService().router.call);
    router.all('/<ignored|.*>', (Request request) => Response.notFound('Route not found'));

    return router;
  }
}
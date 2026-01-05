import 'auth.dart';
import 'invoice.dart';
import 'package:shelf_router/shelf_router.dart';

class Api {
  Router get router {
    final router = Router();

    router.mount('/', AuthEndpoint().router.call);
    router.mount('/', InvoiceEndpoint().router.call);

    return router;
  }
}

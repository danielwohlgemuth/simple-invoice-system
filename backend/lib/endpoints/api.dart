import 'package:shelf_router/shelf_router.dart';
import '../endpoints/auth.dart';
import '../endpoints/invoice.dart';

class Api {
  Router get router {
    final router = Router();

    router.mount('/', AuthEndpoint().router.call);
    router.mount('/', InvoiceEndpoint().router.call);

    return router;
  }
}
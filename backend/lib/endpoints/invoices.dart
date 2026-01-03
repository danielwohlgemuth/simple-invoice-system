import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

class Invoice {
  Router get router {
    final router = Router();

    router.get('/invoices', getInvoiceList);
    router.get('/invoices/<id>', getInvoiceDetail);

    return router;
  }

  Future<Response> getInvoiceList(Request request) async {
    return Response.ok('Invoice List');
  }

  Future<Response> getInvoiceDetail(Request request) async {
    return Response.ok('Invoice Detail');
  }
}
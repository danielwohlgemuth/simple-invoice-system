import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:backend/data/invoice.dart' as data;

class Invoice {
  Router get router {
    final router = Router();

    router.get('/invoice', getInvoiceList);
    router.get('/invoice/<invoiceId>', getInvoiceDetail);

    return router;
  }

  Future<Response> getInvoiceList(Request request) async {
    final response = data.GetInvoiceListResponse(invoices: [
      data.Invoice(invoiceId: '1', companyName: 'Company 1', invoiceNumber: '1', amount: 100),
      data.Invoice(invoiceId: '2', companyName: 'Company 2', invoiceNumber: '2', amount: 200),
    ], success: true);
    return Response.ok(response.toString(), headers: {'Content-Type': 'application/json'});
  }

  Future<Response> getInvoiceDetail(Request request, String invoiceId) async {
    if (invoiceId == '1') {
      final invoice = data.Invoice(invoiceId: '1', companyName: 'Company 1', invoiceNumber: '1', amount: 100);
      final response = data.GetInvoiceDetailResponse(invoice: invoice, success: true);
      return Response.ok(response.toString(), headers: {'Content-Type': 'application/json'});
    }

    final response = data.GetInvoiceDetailResponse(message: 'Invoice not found');
    return Response.ok(response.toString(), headers: {'Content-Type': 'application/json'});
  }
}
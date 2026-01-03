import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:backend/data/invoices.dart';

class Invoices {
  Router get router {
    final router = Router();

    router.get('/invoices', getInvoiceList);
    router.get('/invoices/<id>', getInvoiceDetail);

    return router;
  }

  Future<Response> getInvoiceList(Request request) async {
    final body = await request.readAsString();
    final GetInvoiceListRequest getInvoiceListRequest = GetInvoiceListRequest.fromJsonString(body);

    final response = GetInvoiceListResponse(invoices: [
      Invoice(id: '1', companyName: 'Company 1', invoiceNumber: '1', amount: 100),
      Invoice(id: '2', companyName: 'Company 2', invoiceNumber: '2', amount: 200),
    ], success: true);
    return Response.ok(response.toString(), headers: {'Content-Type': 'application/json'});
  }

  Future<Response> getInvoiceDetail(Request request, String id) async {
    final body = await request.readAsString();
    final GetInvoiceDetailRequest getInvoiceDetailRequest = GetInvoiceDetailRequest(id: id);

    if (getInvoiceDetailRequest.id == '1') {
      final invoice = Invoice(id: '1', companyName: 'Company 1', invoiceNumber: '1', amount: 100);
      final response = GetInvoiceDetailResponse(invoice: invoice, success: true);
      return Response.ok(response.toString(), headers: {'Content-Type': 'application/json'});
    }

    final response = GetInvoiceDetailResponse(message: 'Invoice not found');
    return Response.ok(response.toString(), headers: {'Content-Type': 'application/json'});
  }
}
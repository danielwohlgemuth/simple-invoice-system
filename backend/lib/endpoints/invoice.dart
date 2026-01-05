import '../data/invoice.dart';
import '../services/database.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf/shelf.dart';

class InvoiceEndpoint {
  Router get router {
    final router = Router();

    router.get('/invoice', getInvoiceList);
    router.get('/invoice/<invoiceId>', getInvoiceDetail);

    return router;
  }

  Future<Response> getInvoiceList(Request request) async {
    final dbService = DatabaseService();
    final conn = await dbService.connect();
    final dbResult = await conn.query(
      'SELECT invoice_id, company_name, invoice_number, amount FROM invoice',
    );

    List<Invoice> invoices = [];
    for (final row in dbResult) {
      final invoice = Invoice(
        invoiceId: row['invoice_id'].toString(),
        companyName: row['company_name'],
        invoiceNumber: row['invoice_number'],
        amount: row['amount'],
      );
      invoices.add(invoice);
    }

    final response = GetInvoiceListResponse(invoices: invoices, success: true);
    return Response.ok(
      response.toString(),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<Response> getInvoiceDetail(Request request, String invoiceId) async {
    final dbService = DatabaseService();
    final conn = await dbService.connect();
    final dbResult = await conn.query(
      'SELECT invoice_id, company_name, invoice_number, amount FROM invoice WHERE invoice_id = ?',
      [invoiceId],
    );

    if (dbResult.isNotEmpty) {
      final invoice = Invoice(
        invoiceId: dbResult.first['invoice_id'].toString(),
        companyName: dbResult.first['company_name'],
        invoiceNumber: dbResult.first['invoice_number'],
        amount: dbResult.first['amount'] as double,
      );
      final response = GetInvoiceDetailResponse(
        invoice: invoice,
        success: true,
      );
      return Response.ok(
        response.toString(),
        headers: {'Content-Type': 'application/json'},
      );
    }

    final response = GetInvoiceDetailResponse(message: 'Invoice not found');
    return Response.ok(
      response.toString(),
      headers: {'Content-Type': 'application/json'},
    );
  }
}

import '../data/invoice.dart';
import '../services/database.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf/shelf.dart';

class InvoiceEndpoint {
  final DatabaseService databaseService;

  InvoiceEndpoint({DatabaseService? databaseService})
    : databaseService = databaseService ?? DatabaseService();

  Router get router {
    final router = Router();

    router.get('/invoice', getInvoiceList);
    router.get('/invoice/<invoiceId>', getInvoiceDetail);
    router.post('/invoice', createInvoice);

    return router;
  }

  Future<Response> getInvoiceList(Request request) async {
    final conn = await databaseService.connect();
    final dbResult = await conn.query('CALL get_invoice_list()');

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
    final conn = await databaseService.connect();
    final dbResult = await conn.query('CALL get_invoice(?)', [invoiceId]);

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

  Future<Response> createInvoice(Request request) async {
    final body = await request.readAsString();
    final createRequest = CreateInvoiceRequest.fromJsonString(body);

    final conn = await databaseService.connect();
    final result = await conn.query('CALL create_invoice(?, ?, ?)', [
      createRequest.companyName,
      createRequest.invoiceNumber,
      createRequest.amount,
    ]);

    final invoiceId = result.first['invoice_id']?.toString() ?? '';

    final response = CreateInvoiceResponse(
      invoiceId: invoiceId,
      success: true,
      message: 'Invoice created successfully',
    );
    return Response.ok(
      response.toString(),
      headers: {'Content-Type': 'application/json'},
    );
  }
}

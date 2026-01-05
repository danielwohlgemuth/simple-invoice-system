import '../data/invoice.dart';
import 'package:http/http.dart';

final client = Client();

class InvoiceService {
  static Future<GetInvoiceListResponse> getInvoices() async {
    final response = await client.get(Uri.parse('/api/invoice'));
    if (response.statusCode != 200) {
      return GetInvoiceListResponse(
        success: false,
        message: 'Failed to fetch invoices',
      );
    }
    return GetInvoiceListResponse.fromJsonString(response.body);
  }

  static Future<GetInvoiceDetailResponse?> getInvoice(String invoiceId) async {
    final response = await client.get(Uri.parse('/api/invoice/$invoiceId'));
    if (response.statusCode != 200) {
      return GetInvoiceDetailResponse(
        success: false,
        message: 'Failed to fetch invoice',
      );
    }
    return GetInvoiceDetailResponse.fromJsonString(response.body);
  }
}

import 'package:frontend/data/invoice.dart';

import 'package:http/http.dart';

final client = Client();

class InvoiceService {
  static Future<GetInvoiceListResponse> getInvoices() async {
    final response = await client.get(Uri.parse('/api/invoice'));
    return GetInvoiceListResponse.fromJsonString(response.body);
  }

  static Future<GetInvoiceDetailResponse?> getInvoice(String invoiceId) async {
    final response = await client.get(Uri.parse('/api/invoice/$invoiceId'));
    return GetInvoiceDetailResponse.fromJsonString(response.body);
  }
}

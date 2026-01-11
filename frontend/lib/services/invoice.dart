import '../data/invoice.dart';
import 'package:http/http.dart';

abstract class InvoiceServiceInterface {
  Future<GetInvoiceListResponse> getInvoices();
  Future<GetInvoiceDetailResponse?> getInvoice(String invoiceId);
}

class InvoiceService implements InvoiceServiceInterface {
  final Client _client;
  final String _baseUrl;

  InvoiceService({Client? client, String baseUrl = ''})
    : _client = client ?? Client(),
      _baseUrl = baseUrl;

  @override
  Future<GetInvoiceListResponse> getInvoices() async {
    final response = await _client.get(Uri.parse('$_baseUrl/api/invoice'));
    if (response.statusCode != 200) {
      return GetInvoiceListResponse(
        success: false,
        message: 'Failed to fetch invoices',
      );
    }
    return GetInvoiceListResponse.fromJsonString(response.body);
  }

  @override
  Future<GetInvoiceDetailResponse?> getInvoice(String invoiceId) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/api/invoice/$invoiceId'),
    );
    if (response.statusCode != 200) {
      return GetInvoiceDetailResponse(
        success: false,
        message: 'Failed to fetch invoice',
      );
    }
    return GetInvoiceDetailResponse.fromJsonString(response.body);
  }
}

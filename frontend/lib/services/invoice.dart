import '../data/invoice.dart';
import 'package:http/http.dart';
import 'dart:convert';

abstract class InvoiceServiceInterface {
  Future<GetInvoiceListResponse> getInvoices();
  Future<GetInvoiceDetailResponse?> getInvoice(String invoiceId);
  Future<CreateInvoiceResponse> createInvoice(CreateInvoiceRequest request);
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
      final errorData = jsonDecode(response.body);
      return GetInvoiceListResponse(
        success: false,
        message: errorData['message'] ?? 'Failed to fetch invoices',
      );
    }
    return GetInvoiceListResponse.fromJsonString(response.body);
  }

  @override
  Future<GetInvoiceDetailResponse> getInvoice(String invoiceId) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/api/invoice/$invoiceId'),
    );
    if (response.statusCode != 200) {
      final errorData = jsonDecode(response.body);
      return GetInvoiceDetailResponse(
        success: false,
        message: errorData['message'] ?? 'Failed to fetch invoice',
      );
    }
    return GetInvoiceDetailResponse.fromJsonString(response.body);
  }

  @override
  Future<CreateInvoiceResponse> createInvoice(
    CreateInvoiceRequest request,
  ) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/api/invoice'),
      headers: {'Content-Type': 'application/json'},
      body: request.toJson(),
    );
    if (response.statusCode != 200) {
      final errorData = jsonDecode(response.body);
      return CreateInvoiceResponse(
        success: false,
        message: errorData['message'] ?? 'Failed to create invoice',
      );
    }
    return CreateInvoiceResponse.fromJsonString(response.body);
  }
}

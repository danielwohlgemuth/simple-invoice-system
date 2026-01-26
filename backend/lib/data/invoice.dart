import 'base_response.dart';
import 'json_exception.dart';
import 'dart:convert';

class Invoice {
  final String invoiceId;
  final String companyName;
  final String invoiceNumber;
  final double amount;

  Invoice({
    required this.invoiceId,
    required this.companyName,
    required this.invoiceNumber,
    required this.amount,
  });

  Map<String, dynamic> toJson() {
    return {
      'invoiceId': invoiceId,
      'companyName': companyName,
      'invoiceNumber': invoiceNumber,
      'amount': amount,
    };
  }
}

class GetInvoiceListResponse extends BaseResponse {
  final List<Invoice> invoices;

  GetInvoiceListResponse({
    this.invoices = const [],
    super.success = false,
    super.message = '',
  });

  @override
  String toString() {
    return jsonEncode({
      'invoices': invoices.map((invoice) => invoice.toJson()).toList(),
      'success': success,
      'message': message,
    });
  }
}

class GetInvoiceDetailResponse extends BaseResponse {
  final Invoice? invoice;

  GetInvoiceDetailResponse({
    this.invoice,
    super.success = false,
    super.message = '',
  });

  @override
  String toString() {
    return jsonEncode({
      'invoice': invoice?.toJson(),
      'success': success,
      'message': message,
    });
  }
}

class CreateInvoiceRequest {
  final String companyName;
  final String invoiceNumber;
  final double amount;

  CreateInvoiceRequest({
    required this.companyName,
    required this.invoiceNumber,
    required this.amount,
  });

  factory CreateInvoiceRequest.fromJsonString(String json) {
    try {
      Map<String, dynamic> jsonMap = jsonDecode(json);
      return CreateInvoiceRequest(
        companyName: jsonMap['companyName'] as String,
        invoiceNumber: jsonMap['invoiceNumber'] as String,
        amount: (jsonMap['amount'] as num).toDouble(),
      );
    } catch (e) {
      throw JsonException('Invalid JSON');
    }
  }
}

class CreateInvoiceResponse extends BaseResponse {
  final String? invoiceId;

  CreateInvoiceResponse({
    this.invoiceId,
    super.success = false,
    super.message = '',
  });

  @override
  String toString() {
    return jsonEncode({
      'invoiceId': invoiceId,
      'success': success,
      'message': message,
    });
  }
}

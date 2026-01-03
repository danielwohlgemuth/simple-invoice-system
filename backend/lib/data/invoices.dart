import 'dart:convert';

import 'package:backend/data/base_response.dart';

class Invoice {
  final String id;
  final String companyName;
  final String invoiceNumber;
  final double amount;

  Invoice({required this.id, required this.companyName, required this.invoiceNumber, required this.amount});

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyName': companyName,
      'invoiceNumber': invoiceNumber,
      'amount': amount,
    };
  }
}

class GetInvoiceListRequest {
  GetInvoiceListRequest();

  factory GetInvoiceListRequest.fromJsonString(String json) {
    return GetInvoiceListRequest(
    );
  }
}

class GetInvoiceListResponse extends BaseResponse {
  final List<Invoice> invoices;

  GetInvoiceListResponse({this.invoices = const [], super.success = false, super.message = ''});

  @override
  String toString() {
    return jsonEncode({
      'invoices': invoices.map((invoice) => invoice.toJson()).toList(),
      'success': success,
      'message': message,
    });
  }
}

class GetInvoiceDetailRequest {
  final String id;

  GetInvoiceDetailRequest({required this.id});

  factory GetInvoiceDetailRequest.fromJsonString(String json) {
    Map<String, dynamic> jsonMap = jsonDecode(json);
    return GetInvoiceDetailRequest(
      id: jsonMap['id'] as String,
    );
  }
}

class GetInvoiceDetailResponse extends BaseResponse {
  final Invoice? invoice;

  GetInvoiceDetailResponse({this.invoice, super.success = false, super.message = ''});

  @override
  String toString() {
    return jsonEncode({
      'invoice': invoice?.toJson(),
      'success': success,
      'message': message,
    });
  }
}
import 'base_response.dart';
import 'dart:convert';
import 'package:flutter/material.dart';

class Invoice {
  final String invoiceId;
  final String companyName;
  final String invoiceNumber;
  final double amount;

  const Invoice({
    required this.invoiceId,
    required this.companyName,
    required this.invoiceNumber,
    required this.amount,
  });
}

class GetInvoiceListRequest {
  GetInvoiceListRequest();

  factory GetInvoiceListRequest.fromJsonString(String json) {
    return GetInvoiceListRequest();
  }
}

class GetInvoiceListResponse extends BaseResponse {
  final List<Invoice> invoices;

  GetInvoiceListResponse({
    this.invoices = const [],
    super.success = false,
    super.message = '',
  });

  factory GetInvoiceListResponse.fromJsonString(String json) {
    Map<String, dynamic> jsonMap = jsonDecode(json);
    return GetInvoiceListResponse(
      invoices: (jsonMap['invoices'] as List<dynamic>)
          .map(
            (invoice) => Invoice(
              invoiceId: invoice['invoiceId'] as String,
              companyName: invoice['companyName'] as String,
              invoiceNumber: invoice['invoiceNumber'] as String,
              amount: invoice['amount'] as double,
            ),
          )
          .toList(),
      success: jsonMap['success'] as bool,
      message: jsonMap['message'] as String,
    );
  }
}

class GetInvoiceDetailResponse extends BaseResponse {
  final Invoice? invoice;

  GetInvoiceDetailResponse({
    this.invoice,
    super.success = false,
    super.message = '',
  });

  factory GetInvoiceDetailResponse.fromJsonString(String json) {
    Map<String, dynamic> jsonMap = jsonDecode(json);
    debugPrint(jsonMap.toString());
    return GetInvoiceDetailResponse(
      invoice: jsonMap['invoice'] != null
          ? Invoice(
              invoiceId: jsonMap['invoice']['invoiceId'] as String,
              companyName: jsonMap['invoice']['companyName'] as String,
              invoiceNumber: jsonMap['invoice']['invoiceNumber'] as String,
              amount: jsonMap['invoice']['amount'] as double,
            )
          : null,
      success: jsonMap['success'] as bool,
      message: jsonMap['message'] as String,
    );
  }
}

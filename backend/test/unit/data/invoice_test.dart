import 'dart:convert';

import 'package:test/test.dart';
import 'package:backend/data/invoice.dart';

void main() {
  group('Invoice', () {
    group('constructor', () {
      test('creates Invoice with all required fields', () {
        const invoiceId = 'INV-001';
        const companyName = 'Test Company';
        const invoiceNumber = '2024-001';
        const amount = 1500.50;

        final invoice = Invoice(
          invoiceId: invoiceId,
          companyName: companyName,
          invoiceNumber: invoiceNumber,
          amount: amount,
        );

        expect(invoice.invoiceId, invoiceId);
        expect(invoice.companyName, companyName);
        expect(invoice.invoiceNumber, invoiceNumber);
        expect(invoice.amount, amount);
      });
    });

    group('toJson', () {
      test('returns valid JSON map with all fields', () {
        const invoiceId = 'INV-001';
        const companyName = 'Test Company';
        const invoiceNumber = '2024-001';
        const amount = 1500.50;

        final invoice = Invoice(
          invoiceId: invoiceId,
          companyName: companyName,
          invoiceNumber: invoiceNumber,
          amount: amount,
        );

        final result = invoice.toJson();

        expect(result, isA<Map<String, dynamic>>());
        expect(result.length, 4);
        expect(result['invoiceId'], invoiceId);
        expect(result['companyName'], companyName);
        expect(result['invoiceNumber'], invoiceNumber);
        expect(result['amount'], amount);
      });
    });
  });

  group('GetInvoiceListResponse', () {
    group('constructor', () {
      test('creates GetInvoiceListResponse with default values', () {
        final response = GetInvoiceListResponse();

        expect(response.invoices, isEmpty);
        expect(response.success, false);
        expect(response.message, '');
      });

      test('creates GetInvoiceListResponse with custom values', () {
        const success = true;
        const message = 'Invoices retrieved successfully';

        final response = GetInvoiceListResponse(
          success: success,
          message: message,
        );

        expect(response.invoices, isEmpty);
        expect(response.success, success);
        expect(response.message, message);
      });

      test('creates GetInvoiceListResponse with invoices', () {
        final invoices = [
          Invoice(
            invoiceId: 'INV-001',
            companyName: 'Company A',
            invoiceNumber: '2024-001',
            amount: 100.0,
          ),
          Invoice(
            invoiceId: 'INV-002',
            companyName: 'Company B',
            invoiceNumber: '2024-002',
            amount: 200.0,
          ),
        ];

        final response = GetInvoiceListResponse(
          invoices: invoices,
          success: true,
          message: 'Success',
        );

        expect(response.invoices.length, 2);
        expect(response.invoices[0].invoiceId, 'INV-001');
        expect(response.invoices[1].invoiceId, 'INV-002');
      });
    });

    group('toString', () {
      test('returns valid JSON string with empty invoices', () {
        const success = true;
        const message = 'No invoices found';

        final response = GetInvoiceListResponse(
          success: success,
          message: message,
        );

        final result = response.toString();
        final decoded = jsonDecode(result) as Map<String, dynamic>;

        expect(decoded['invoices'], isEmpty);
        expect(decoded['success'], success);
        expect(decoded['message'], message);
      });

      test('returns valid JSON string with invoices', () {
        final invoices = [
          Invoice(
            invoiceId: 'INV-001',
            companyName: 'Test Company',
            invoiceNumber: '2024-001',
            amount: 150.50,
          ),
        ];

        final response = GetInvoiceListResponse(
          invoices: invoices,
          success: true,
          message: 'Success',
        );

        final result = response.toString();
        final decoded = jsonDecode(result) as Map<String, dynamic>;

        expect(decoded['invoices'], isA<List>());
        expect(decoded['invoices'].length, 1);

        final invoiceData = decoded['invoices'][0] as Map<String, dynamic>;
        expect(invoiceData['invoiceId'], 'INV-001');
        expect(invoiceData['companyName'], 'Test Company');
        expect(invoiceData['invoiceNumber'], '2024-001');
        expect(invoiceData['amount'], 150.50);
        expect(decoded['success'], true);
        expect(decoded['message'], 'Success');
      });
    });
  });

  group('GetInvoiceDetailResponse', () {
    group('constructor', () {
      test('creates GetInvoiceDetailResponse with default values', () {
        final response = GetInvoiceDetailResponse();

        expect(response.invoice, isNull);
        expect(response.success, false);
        expect(response.message, '');
      });

      test('creates GetInvoiceDetailResponse with custom values', () {
        const success = true;
        const message = 'Invoice found';

        final response = GetInvoiceDetailResponse(
          success: success,
          message: message,
        );

        expect(response.invoice, isNull);
        expect(response.success, success);
        expect(response.message, message);
      });

      test('creates GetInvoiceDetailResponse with invoice', () {
        final invoice = Invoice(
          invoiceId: 'INV-001',
          companyName: 'Test Company',
          invoiceNumber: '2024-001',
          amount: 150.50,
        );

        final response = GetInvoiceDetailResponse(
          invoice: invoice,
          success: true,
          message: 'Invoice found',
        );

        expect(response.invoice?.invoiceId, 'INV-001');
        expect(response.success, true);
        expect(response.message, 'Invoice found');
      });
    });

    group('toString', () {
      test('returns valid JSON string with null invoice', () {
        const success = false;
        const message = 'Invoice not found';

        final response = GetInvoiceDetailResponse(
          success: success,
          message: message,
        );

        final result = response.toString();
        final decoded = jsonDecode(result) as Map<String, dynamic>;

        expect(decoded['invoice'], isNull);
        expect(decoded['success'], success);
        expect(decoded['message'], message);
      });

      test('returns valid JSON string with invoice', () {
        final invoice = Invoice(
          invoiceId: 'INV-001',
          companyName: 'Test Company',
          invoiceNumber: '2024-001',
          amount: 150.50,
        );

        final response = GetInvoiceDetailResponse(
          invoice: invoice,
          success: true,
          message: 'Success',
        );

        final result = response.toString();
        final decoded = jsonDecode(result) as Map<String, dynamic>;

        expect(decoded['invoice'], isA<Map<String, dynamic>>());

        final invoiceData = decoded['invoice'] as Map<String, dynamic>;
        expect(invoiceData['invoiceId'], 'INV-001');
        expect(invoiceData['companyName'], 'Test Company');
        expect(invoiceData['invoiceNumber'], '2024-001');
        expect(invoiceData['amount'], 150.50);
        expect(decoded['success'], true);
        expect(decoded['message'], 'Success');
      });
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/invoice.dart';

void main() {
  group('Invoice', () {
    test('creates Invoice with required fields', () {
      final invoice = Invoice(
        invoiceId: 'inv-123',
        companyName: 'Test Company',
        invoiceNumber: 'INV-001',
        amount: 100.0,
      );

      expect(invoice.invoiceId, 'inv-123');
      expect(invoice.companyName, 'Test Company');
      expect(invoice.invoiceNumber, 'INV-001');
      expect(invoice.amount, 100.0);
    });
  });

  group('GetInvoiceListRequest', () {
    test('creates GetInvoiceListRequest', () {
      final request = GetInvoiceListRequest();
      expect(request, isA<GetInvoiceListRequest>());
    });

    test('fromJsonString creates GetInvoiceListRequest', () {
      final request = GetInvoiceListRequest.fromJsonString('{}');
      expect(request, isA<GetInvoiceListRequest>());
    });
  });

  group('GetInvoiceListResponse', () {
    test('creates GetInvoiceListResponse with default values', () {
      final response = GetInvoiceListResponse();

      expect(response.invoices, isEmpty);
      expect(response.success, false);
      expect(response.message, '');
    });

    test('creates GetInvoiceListResponse with custom values', () {
      final invoice = Invoice(
        invoiceId: 'inv-123',
        companyName: 'Test Company',
        invoiceNumber: 'INV-001',
        amount: 100.0,
      );

      final response = GetInvoiceListResponse(
        invoices: [invoice],
        success: true,
        message: 'Success',
      );

      expect(response.invoices.length, 1);
      expect(response.invoices.first.invoiceId, 'inv-123');
      expect(response.success, true);
      expect(response.message, 'Success');
    });

    test('fromJsonString parses valid JSON', () {
      const json = '''
      {
        "invoices": [
          {
            "invoiceId": "inv-123",
            "companyName": "Test Company",
            "invoiceNumber": "INV-001",
            "amount": 100.0
          }
        ],
        "success": true,
        "message": "Success"
      }
      ''';

      final response = GetInvoiceListResponse.fromJsonString(json);

      expect(response.invoices.length, 1);
      expect(response.invoices.first.invoiceId, 'inv-123');
      expect(response.invoices.first.companyName, 'Test Company');
      expect(response.invoices.first.invoiceNumber, 'INV-001');
      expect(response.invoices.first.amount, 100.0);
      expect(response.success, true);
      expect(response.message, 'Success');
    });

    test('fromJsonString handles empty invoices array', () {
      const json = '{"invoices": [], "success": false, "message": "No invoices"}';

      final response = GetInvoiceListResponse.fromJsonString(json);

      expect(response.invoices, isEmpty);
      expect(response.success, false);
      expect(response.message, 'No invoices');
    });
  });

  group('GetInvoiceDetailResponse', () {
    test('creates GetInvoiceDetailResponse with default values', () {
      final response = GetInvoiceDetailResponse();

      expect(response.invoice, null);
      expect(response.success, false);
      expect(response.message, '');
    });

    test('creates GetInvoiceDetailResponse with custom values', () {
      final invoice = Invoice(
        invoiceId: 'inv-123',
        companyName: 'Test Company',
        invoiceNumber: 'INV-001',
        amount: 100.0,
      );

      final response = GetInvoiceDetailResponse(
        invoice: invoice,
        success: true,
        message: 'Success',
      );

      expect(response.invoice?.invoiceId, 'inv-123');
      expect(response.success, true);
      expect(response.message, 'Success');
    });

    test('fromJsonString parses valid JSON with invoice', () {
      const json = '''
      {
        "invoice": {
          "invoiceId": "inv-123",
          "companyName": "Test Company",
          "invoiceNumber": "INV-001",
          "amount": 100.0
        },
        "success": true,
        "message": "Success"
      }
      ''';

      final response = GetInvoiceDetailResponse.fromJsonString(json);

      expect(response.invoice?.invoiceId, 'inv-123');
      expect(response.invoice?.companyName, 'Test Company');
      expect(response.invoice?.invoiceNumber, 'INV-001');
      expect(response.invoice?.amount, 100.0);
      expect(response.success, true);
      expect(response.message, 'Success');
    });

    test('fromJsonString handles null invoice', () {
      const json = '{"invoice": null, "success": false, "message": "Not found"}';

      final response = GetInvoiceDetailResponse.fromJsonString(json);

      expect(response.invoice, null);
      expect(response.success, false);
      expect(response.message, 'Not found');
    });
  });
}

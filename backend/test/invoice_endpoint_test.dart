import 'dart:convert';

import 'package:mysql1/mysql1.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import 'package:backend/data/invoice.dart';
import 'package:backend/endpoints/invoice.dart';
import 'package:backend/services/database.dart';

class MockDatabaseService implements DatabaseService {
  List<Map<String, dynamic>> mockData;
  int _connectCallCount = 0;

  MockDatabaseService({List<Map<String, dynamic>>? mockData})
      : mockData = mockData ?? [];

  int get connectCallCount => _connectCallCount;

  @override
  Future<MySqlConnection> connect() async {
    _connectCallCount++;
    return MockConnection(mockData);
  }

  @override
  Future<void> runMigrations() async {
    // Mock implementation - no-op for tests
  }
}

class MockConnection implements MySqlConnection {
  final List<Map<String, dynamic>> mockData;

  MockConnection(this.mockData);

  @override
  Future<Results> query(String sql, [List<Object?>? values]) async {
    return MockResults(mockData);
  }

  @override
  Future<void> close() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => Future.value();
}

class MockResults implements Results {
  final List<Map<String, dynamic>> mockData;

  MockResults(this.mockData);

  @override
  bool get isNotEmpty => mockData.isNotEmpty;

  @override
  Iterator<ResultRow> get iterator => mockData.map((data) => MockResultRow(data)).iterator;

  @override
  ResultRow get first => MockResultRow(mockData.first);

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class MockResultRow implements ResultRow {
  final Map<String, dynamic> data;

  MockResultRow(this.data);

  @override
  dynamic operator [](dynamic field) => data[field.toString()];

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  group('InvoiceEndpoint', () {
    late InvoiceEndpoint invoiceEndpoint;
    late MockDatabaseService mockDatabaseService;

    setUp(() {
      mockDatabaseService = MockDatabaseService();
      invoiceEndpoint = InvoiceEndpoint(databaseService: mockDatabaseService);
    });

    test('getInvoiceList returns success response with invoices', () async {
      final mockData = [
        {
          'invoice_id': '1',
          'company_name': 'Test Company',
          'invoice_number': 'INV-001',
          'amount': 100.0,
        },
        {
          'invoice_id': '2',
          'company_name': 'Another Company',
          'invoice_number': 'INV-002',
          'amount': 200.0,
        },
      ];

      mockDatabaseService.mockData.addAll(mockData);
      final request = Request('GET', Uri.parse('http://localhost/invoice'));

      final response = await invoiceEndpoint.getInvoiceList(request);

      expect(response.statusCode, 200);
      expect(response.headers['content-type'], 'application/json');

      final responseBody = jsonDecode(await response.readAsString());
      expect(responseBody['success'], true);
      expect(responseBody['invoices'], isA<List>());
      expect(responseBody['invoices'].length, 2);
      expect(responseBody['invoices'][0]['invoiceId'], '1');
      expect(responseBody['invoices'][0]['companyName'], 'Test Company');
      expect(responseBody['invoices'][0]['invoiceNumber'], 'INV-001');
      expect(responseBody['invoices'][0]['amount'], 100.0);
      expect(mockDatabaseService.connectCallCount, 1);
    });

    test('getInvoiceList returns empty list when no invoices', () async {
      final request = Request('GET', Uri.parse('http://localhost/invoice'));

      final response = await invoiceEndpoint.getInvoiceList(request);

      expect(response.statusCode, 200);
      expect(response.headers['content-type'], 'application/json');

      final responseBody = jsonDecode(await response.readAsString());
      expect(responseBody['success'], true);
      expect(responseBody['invoices'], isA<List>());
      expect(responseBody['invoices'].length, 0);
      expect(mockDatabaseService.connectCallCount, 1);
    });

    test('getInvoiceDetail returns success response when invoice found', () async {
      final mockData = [
        {
          'invoice_id': '123',
          'company_name': 'Test Company',
          'invoice_number': 'INV-123',
          'amount': 150.50,
        }
      ];

      mockDatabaseService.mockData.addAll(mockData);
      final request = Request('GET', Uri.parse('http://localhost/invoice/123'));

      final response = await invoiceEndpoint.getInvoiceDetail(request, '123');

      expect(response.statusCode, 200);
      expect(response.headers['content-type'], 'application/json');

      final responseBody = jsonDecode(await response.readAsString());
      expect(responseBody['success'], true);
      expect(responseBody['invoice'], isNotNull);
      expect(responseBody['invoice']['invoiceId'], '123');
      expect(responseBody['invoice']['companyName'], 'Test Company');
      expect(responseBody['invoice']['invoiceNumber'], 'INV-123');
      expect(responseBody['invoice']['amount'], 150.50);
      expect(mockDatabaseService.connectCallCount, 1);
    });

    test('getInvoiceDetail returns success response with message when invoice not found', () async {
      final request = Request('GET', Uri.parse('http://localhost/invoice/999'));

      final response = await invoiceEndpoint.getInvoiceDetail(request, '999');

      expect(response.statusCode, 200);
      expect(response.headers['content-type'], 'application/json');

      final responseBody = jsonDecode(await response.readAsString());
      expect(responseBody['success'], false);
      expect(responseBody['invoice'], isNull);
      expect(responseBody['message'], 'Invoice not found');
      expect(mockDatabaseService.connectCallCount, 1);
    });
  });
}

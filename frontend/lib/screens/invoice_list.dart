import '../data/invoice.dart';
import '../services/invoice.dart';
import '../widgets/baseappbar.dart';
import '../widgets/snackbar_utils.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InvoiceListScreen extends StatefulWidget {
  const InvoiceListScreen({super.key});

  @override
  State<InvoiceListScreen> createState() => _InvoiceListScreenState();
}

class _InvoiceListScreenState extends State<InvoiceListScreen> {
  List<Invoice> invoices = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInvoices();
  }

  Future<void> _loadInvoices() async {
    final invoicesResponse = await InvoiceService().getInvoices();

    if (invoicesResponse.success && mounted) {
      setState(() {
        invoices = invoicesResponse.invoices;
        isLoading = false;
      });
    } else if (!invoicesResponse.success && mounted) {
      SnackbarUtils.showError(context, invoicesResponse.message);
    }
  }

  void _handleViewDetail(String invoiceId) {
    context.go('/invoice/$invoiceId');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BaseAppBar(title: 'Invoice List'),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: invoices.isEmpty
                  ? const Center(child: Text('No invoices found'))
                  : Align(
                      alignment: Alignment.topCenter,
                      child: SizedBox(
                        width: 600,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: PaginatedDataTable(
                            columns: const <DataColumn>[
                              DataColumn(
                                label: Text(
                                  'Company',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  'Invoice Number',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  'Amount',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  'Detail',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                            source: _InvoiceDataSource(
                              invoices,
                              isLoading,
                              _handleViewDetail,
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/invoice/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _InvoiceDataSource extends DataTableSource {
  final List<Invoice> invoices;
  final bool isLoading;
  final Function(String) onViewDetail;

  _InvoiceDataSource(this.invoices, this.isLoading, this.onViewDetail);

  @override
  DataRow? getRow(int index) {
    if (index >= invoices.length) return null;

    final invoice = invoices[index];
    return DataRow.byIndex(
      index: index,
      cells: <DataCell>[
        DataCell(Text(invoice.companyName)),
        DataCell(Text(invoice.invoiceNumber)),
        DataCell(Text(invoice.amount.toString())),
        DataCell(
          ElevatedButton(
            onPressed: isLoading ? null : () => onViewDetail(invoice.invoiceId),
            child: const Text('View'),
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => invoices.length;

  @override
  int get selectedRowCount => 0;

  void selectAll(bool checked) {}
}

import '../data/invoice.dart';
import '../services/invoice.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    final loadedInvoices = await InvoiceService().getInvoices();
    setState(() {
      invoices = loadedInvoices.invoices;
      isLoading = false;
    });
  }

  void _handleViewDetail(String invoiceId) {
    context.go('/invoice/$invoiceId');
  }

  void _handleLogout() {
    final prefs = SharedPreferencesAsync();
    prefs.setString('token', '');
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Invoice List'),
        actions: [
          IconButton(onPressed: _handleLogout, icon: const Icon(Icons.logout)),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DataTable(
                      columns: const <DataColumn>[
                        DataColumn(
                          label: Expanded(
                            child: Text(
                              'Company',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Expanded(
                            child: Text(
                              'Invoice Number',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Expanded(
                            child: Text(
                              'Amount',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Detail',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      rows: invoices
                          .map(
                            (invoice) => DataRow(
                              cells: <DataCell>[
                                DataCell(Text(invoice.companyName)),
                                DataCell(Text(invoice.invoiceNumber)),
                                DataCell(Text(invoice.amount.toString())),
                                DataCell(
                                  ElevatedButton(
                                    onPressed: isLoading
                                        ? null
                                        : () {
                                            _handleViewDetail(
                                              invoice.invoiceId,
                                            );
                                          },
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [Text('View')],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
                if (invoices.isEmpty) const Text('No invoices found'),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/invoice/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

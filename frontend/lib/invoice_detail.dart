import 'package:flutter/material.dart';

class InvoiceDetailPage extends StatefulWidget {
  const InvoiceDetailPage({super.key});

  @override
  State<InvoiceDetailPage> createState() => _InvoiceDetailPageState();
}

class _InvoiceDetailPageState extends State<InvoiceDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Invoice Detail'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('Sarah'),
            Text('19'),
          ],
        ),
      ),
    );
  }
}
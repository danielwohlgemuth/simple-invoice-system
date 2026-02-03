import 'dart:convert';
import 'dart:js_interop';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:web/web.dart' as web;

import '../data/invoice.dart';
import '../services/invoice.dart';

class InvoiceCreateScreen extends StatefulWidget {
  const InvoiceCreateScreen({super.key});

  @override
  State<InvoiceCreateScreen> createState() => _InvoiceCreateScreenState();
}

class _InvoiceCreateScreenState extends State<InvoiceCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _companyNameController = TextEditingController();
  final _invoiceNumberController = TextEditingController();
  final _amountController = TextEditingController();
  bool _isLoading = false;
  bool _isPreviewMode = false;
  String? _capturedImageBase64;

  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  String? _selectedCameraId;
  bool _isCameraInitialized = false;

  @override
  void dispose() {
    _companyNameController.dispose();
    _invoiceNumberController.dispose();
    _amountController.dispose();
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  Future<void> _initializeCameras() async {
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        setState(() {
          _selectedCameraId = _cameras!.first.name;
        });
      }
    } catch (e) {
      debugPrint('Camera initialization failed: $e');
    }
  }

  Future<void> _startCameraPreview() async {
    setState(() {
      _isPreviewMode = true;
    });

    try {
      if (_cameras == null) {
        await _initializeCameras();
      }
      await _initializeCameraController();
    } catch (e) {
      debugPrint('Camera controller initialization failed: $e');
    }
  }

  Future<void> _initializeCameraController() async {
    if (_selectedCameraId == null || _cameras == null) return;

    final camera = _cameras!.firstWhere(
      (cam) => cam.name == _selectedCameraId,
      orElse: () => _cameras!.first,
    );

    _cameraController = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await _cameraController!.initialize();
    setState(() {
      _isCameraInitialized = true;
    });
  }

  Future<void> _captureFromPreview() async {
    if (_isCameraInitialized && _cameraController != null) {
      try {
        final image = await _cameraController!.takePicture();
        final bytes = await image.readAsBytes();
        final base64String = base64Encode(bytes);

        setState(() {
          _capturedImageBase64 = base64String;
          _isPreviewMode = false;
        });

        await _cameraController?.dispose();
        setState(() {
          _isCameraInitialized = false;
        });
      } catch (e) {
        debugPrint('Flutter capture from preview failed: $e');
      }
    }
  }

  void _closePreview() async {
    await _cameraController?.dispose();
    setState(() {
      _isPreviewMode = false;
      _isCameraInitialized = false;
    });
  }

  void _handleCreateInvoice() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final request = CreateInvoiceRequest(
        companyName: _companyNameController.text,
        invoiceNumber: _invoiceNumberController.text,
        amount: double.parse(_amountController.text),
      );

      final invoiceService = InvoiceService();
      final response = await invoiceService.createInvoice(request);

      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        if (response.success && response.invoiceId != null) {
          context.go('/invoice/${response.invoiceId}');
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Create Invoice'),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!_isPreviewMode) ...[
                      ElevatedButton.icon(
                        onPressed: _startCameraPreview,
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Scan Invoice'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (_isPreviewMode) ...[
                      Container(
                        height: 300,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            if (_cameras != null &&
                                _cameras!.length > 1 &&
                                _cameraController != null)
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: DropdownButton<String>(
                                  value: _selectedCameraId,
                                  hint: const Text('Select Camera'),
                                  isExpanded: true,
                                  items: _cameras!
                                      .map<DropdownMenuItem<String>>((camera) {
                                        return DropdownMenuItem<String>(
                                          value: camera.name,
                                          child: Text(camera.name),
                                        );
                                      })
                                      .toList(),
                                  onChanged: (value) async {
                                    setState(() {
                                      _selectedCameraId = value;
                                      _isCameraInitialized = false;
                                    });
                                  },
                                ),
                              ),
                            Expanded(
                              child: _isCameraInitialized
                                  ? _cameraController != null
                                        ? CameraPreview(_cameraController!)
                                        : const Center(
                                            child: Text(
                                              'Web camera preview active',
                                            ),
                                          )
                                  : const Center(
                                      child: CircularProgressIndicator(),
                                    ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: _captureFromPreview,
                                    icon: const Icon(Icons.camera),
                                    label: const Text('Capture'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                  ElevatedButton.icon(
                                    onPressed: _closePreview,
                                    icon: const Icon(Icons.close),
                                    label: const Text('Cancel'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (_capturedImageBase64 != null) ...[
                      Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          border: Border.all(color: Colors.green),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.green),
                            const SizedBox(width: 8),
                            const Text('Image captured successfully'),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  _capturedImageBase64 = null;
                                });
                              },
                              icon: const Icon(Icons.clear),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    TextFormField(
                      controller: _companyNameController,
                      decoration: const InputDecoration(
                        labelText: 'Company',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a company name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _invoiceNumberController,
                      decoration: const InputDecoration(
                        labelText: 'Invoice Number',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter an invoice number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _amountController,
                      decoration: const InputDecoration(
                        labelText: 'Amount',
                        border: OutlineInputBorder(),
                        prefixText: '\$ ',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter an amount';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _handleCreateInvoice,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator()
                          : const Text('Create Invoice'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

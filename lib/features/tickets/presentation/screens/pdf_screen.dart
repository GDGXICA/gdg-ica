import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewerAlternative extends StatelessWidget {
  final File pdfFile;

  const PdfViewerAlternative({super.key, required this.pdfFile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ver PDF")),
      body: SfPdfViewer.file(pdfFile),
    );
  }
}

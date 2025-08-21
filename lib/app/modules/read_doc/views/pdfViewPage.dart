import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:get/get.dart';
import 'package:levelup/app/modules/read_doc/controllers/read_doc_controller.dart';

class PdfViewPage extends StatelessWidget {
  final String url;
  final String title;
  PdfViewPage({super.key, required this.url, required this.title});
  final ReadDocController pdfController = Get.put(ReadDocController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true),
      body: const PDF().cachedFromUrl(
        url, // Provide the URL of the PDF file
        placeholder:
            (progress) => Center(
              child: Text('$progress %'), // Show loading progress
            ),
        errorWidget:
            (error) => Center(child: Text('Failed to load PDF: $error')),
      ),
    );
  }
}

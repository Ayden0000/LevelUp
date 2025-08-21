import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/app/modules/read_doc/views/pdfListTile.dart';

import '../controllers/read_doc_controller.dart';

class ReadDocView extends GetView<ReadDocController> {
  const ReadDocView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PDFs'), centerTitle: true),
      body: Obx(() {
        if (controller.pdfList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.pdfList.length,
          itemBuilder: (context, index) {
            return PdfListTile(pdfModel: controller.pdfList[index]);
          },
        );
      }),
    );
  }
}

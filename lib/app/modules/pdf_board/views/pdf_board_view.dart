import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/app/modules/admin_home/views/widgets/pdf_dialog.dart';
import 'package:levelup/app/modules/pdf_board/views/pdfWidget.dart';

import '../controllers/pdf_board_controller.dart';

class PdfBoardView extends GetView<PdfBoardController> {
  const PdfBoardView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PDFs'), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.pdfList.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                itemCount: controller.pdfList.length,
                itemBuilder: (context, index) {
                  return Pdfwidget(user: controller.pdfList[index]);
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          Get.dialog(PdfDialog());
        },
        label: const Text('Add PDF', style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.add, color: Colors.white),
        backgroundColor: const Color(0xFF8E2DE2),
      ),
    );
  }
}

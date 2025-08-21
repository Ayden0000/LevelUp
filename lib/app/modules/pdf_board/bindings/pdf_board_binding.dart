import 'package:get/get.dart';

import '../controllers/pdf_board_controller.dart';

class PdfBoardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PdfBoardController>(
      () => PdfBoardController(),
    );
  }
}

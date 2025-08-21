import 'package:get/get.dart';

import '../controllers/video_board_controller.dart';

class VideoBoardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VideoBoardController>(
      () => VideoBoardController(),
    );
  }
}

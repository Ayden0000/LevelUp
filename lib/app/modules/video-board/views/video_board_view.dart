import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:levelup/app/modules/admin_home/views/widgets/upload_dialog.dart';
import 'package:levelup/app/modules/video_board/views/videoWidget.dart';

import '../controllers/video_board_controller.dart';

class VideoBoardView extends GetView<VideoBoardController> {
  const VideoBoardView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Videos'), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.videoList.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                itemCount: controller.videoList.length,
                itemBuilder: (context, index) {
                  return Videowidget(video: controller.videoList[index]);
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.dialog(UploadVideoDialog());

          controller.fetchVideos();
        },
        label: const Text('Add Video', style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.add, color: Colors.white),
        backgroundColor: const Color(0xFF8E2DE2),
      ),
    );
  }
}

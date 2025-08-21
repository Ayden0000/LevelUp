import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/app/modules/watch_training/views/videoTile.dart';

import '../controllers/watch_training_controller.dart';

class WatchTrainingView extends GetView<WatchTrainingController> {
  const WatchTrainingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Videos'), centerTitle: true),
      body: Obx(() {
        if (controller.videoList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.videoList.length,
          itemBuilder: (context, index) {
            return Videotile(video: controller.videoList[index]);
          },
        );
      }),
    );
  }
}

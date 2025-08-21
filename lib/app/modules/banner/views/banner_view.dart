import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/app/modules/banner/controllers/banner_controller.dart';
import 'package:levelup/app/modules/banner/views/banner_widget.dart';

class BannerView extends GetView<BannerController> {
  const BannerView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('banner Accounts'), centerTitle: true),
      body: Obx(() {
        if (controller.bannerList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.bannerList.length,
          itemBuilder: (context, index) {
            return Column(
              children: [
                BannerWidget(banner: controller.bannerList[index]),
                const SizedBox(height: 30),
              ],
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          controller.chooseImage();
        },
        label: const Text('Add Banner', style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.add, color: Colors.white),
        backgroundColor: const Color(0xFF8E2DE2),
      ),
    );
  }
}

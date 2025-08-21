import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart'; // Import the GetWidget package
import 'package:levelup/app/data/banner_model.dart';
import 'package:levelup/app/modules/banner/controllers/banner_controller.dart';

class BannerWidget extends StatelessWidget {
  final BannerModel banner;
  final BannerController controller = Get.find();

  BannerWidget({super.key, required this.banner});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: GFCard(
        boxFit: BoxFit.cover,
        content: Column(
          children: [
            SizedBox(
              height: size.width * 0.4, // Set the height of the image
              width: double.infinity, // Make the width expand to full width
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10), // Rounded corners
                child: FancyShimmerImage(
                  imageUrl: banner.imageUrl,
                  boxFit: BoxFit.cover, // Cover to fill the area
                  errorWidget: const Icon(
                    Icons.dangerous,
                    color: Colors.red,
                    size: 28,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GFButton(
                  onPressed: () {
                    controller.fetchandsetbanners(banner);
                    controller.editImage();
                  },
                  text: 'Edit',
                  color: const Color(0xFF8E2DE2),
                  icon: const Icon(Icons.edit, color: Colors.white),
                  size: GFSize.SMALL,
                ),
                GFButton(
                  onPressed: () {
                    _showDeleteConfirmation(context, banner);
                  },
                  text: 'Delete',
                  color: Colors.red,
                  icon: const Icon(Icons.delete, color: Colors.white),
                  size: GFSize.SMALL,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, BannerModel banner) {
    Get.defaultDialog(
      title: "Delete Banner",
      middleText: "Are you sure you want to delete this Banner?",
      textConfirm: "Yes",
      textCancel: "No",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deletebanner(banner);
        Get.back();
      },
      onCancel: () {},
    );
  }
}

import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/video.model.dart';
import 'package:levelup/app/modules/video_board/controllers/video_board_controller.dart';

class Videowidget extends StatelessWidget {
  final VideoModel video;
  final VideoBoardController controller = Get.find();

  Videowidget({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Slidable(
        key: ValueKey(video.id),
        // Set action panes to be slightly visible by default
        startActionPane: ActionPane(
          motion: const StretchMotion(),
          extentRatio: 0.3, // Reveal part of the action pane
          children: [
            SlidableAction(
              onPressed: (context) => _showEditvideoDialog(context, video),
              backgroundColor: const Color(0xFF8E2DE2),
              foregroundColor: Colors.white,
              icon: Icons.edit,
              label: 'Edit',
            ),
          ],
        ),
        endActionPane: ActionPane(
          motion: const StretchMotion(),
          extentRatio: 0.3, // Reveal part of the action pane
          children: [
            SlidableAction(
              onPressed: (context) => _showDeleteConfirmation(context, video),
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: 'Delete',
            ),
          ],
        ),
        child: Card(
          elevation: 2,
          child: Stack(
            children: [
              // Adding visual hint for sliding
              Positioned.fill(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 30,
                      color: const Color(0xFF8E2DE2).withOpacity(0.2),
                      child: const Icon(
                        Icons.arrow_circle_left,
                        color: Colors.white,
                      ),
                    ),
                    Container(
                      width: 30,
                      color: Colors.red.withOpacity(0.2),
                      child: const Icon(
                        Icons.arrow_circle_right,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: FancyShimmerImage(
                  height: size.width * 0.15,
                  width: size.width * 0.15,
                  errorWidget: const Icon(
                    Icons.dangerous,
                    color: Colors.red,
                    size: 28,
                  ),
                  imageUrl: video.thumbnail,
                  boxFit: BoxFit.fill,
                ),
                title: Text(video.name),
                subtitle: Text(video.duration.toString()),
                trailing: Text(video.desc),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditvideoDialog(BuildContext context, VideoModel video) {
    final videonameController = TextEditingController(text: video.name);
    final phoneNumberController = TextEditingController(text: video.desc);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(10),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      "Edit video",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: videonameController,
                      decoration: const InputDecoration(
                        labelText: "Video Name",
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: phoneNumberController,
                      decoration: const InputDecoration(
                        labelText: "Video Description",
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        child: const Text("Cancel"),
                        onPressed: () {
                          Get.back();
                        },
                      ),
                      ElevatedButton(
                        child: const Text("Save"),
                        onPressed: () {
                          video.name = videonameController.text;
                          video.desc = phoneNumberController.text;

                          controller.editvideo(video);
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, VideoModel video) {
    Get.defaultDialog(
      title: "Delete Video",
      middleText: "Are you sure you want to delete this Video?",
      textConfirm: "Yes",
      textCancel: "No",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deletevideo(video);
        Get.back();
      },
      onCancel: () {},
    );
  }
}

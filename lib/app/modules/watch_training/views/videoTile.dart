import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/video.model.dart';
import 'package:levelup/app/modules/watch_training/controllers/watch_training_controller.dart';
import 'package:levelup/app/modules/watch_training/views/video_player_screen.dart';

class Videotile extends StatelessWidget {
  final VideoModel video;
  final WatchTrainingController controller = Get.find();

  Videotile({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: InkWell(
        onTap: () {
          Get.to(
            () => FullScreenVideoView(videoUrl: video.url, title: video.name),
          );
        },
        child: Card(
          elevation: 2,
          child: ListTile(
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
            subtitle: Text("${video.duration} mins"),
            trailing: Text(video.desc),
          ),
        ),
      ),
    );
  }
}

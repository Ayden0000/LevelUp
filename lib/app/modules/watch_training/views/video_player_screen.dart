import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/app/modules/watch_training/controllers/watch_training_controller.dart';
import 'package:video_player/video_player.dart';

class FullScreenVideoView extends StatelessWidget {
  final String videoUrl;
  final String title;

  const FullScreenVideoView({
    super.key,
    required this.videoUrl,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final WatchTrainingController videoController = Get.put(
      WatchTrainingController(),
    );

    // Initialize the video when the screen is opened
    videoController.initializeVideo(videoUrl);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
            Get.delete<
              WatchTrainingController
            >(); // Delete the controller on back
          },
        ),
      ),
      body: GetBuilder<WatchTrainingController>(
        builder: (controller) {
          return FutureBuilder(
            future: controller.initializeVideoPlayerFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return Column(
                  children: [
                    // Video display
                    Expanded(
                      child: Center(
                        child: AspectRatio(
                          aspectRatio:
                              controller
                                  .videoPlayerController
                                  .value
                                  .aspectRatio,
                          child: VideoPlayer(controller.videoPlayerController),
                        ),
                      ),
                    ),

                    // Video Progress Bar
                    VideoProgressIndicator(
                      controller.videoPlayerController,
                      allowScrubbing: true,
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 16,
                      ),
                    ),

                    // Video control buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Skip -10 seconds
                          IconButton(
                            icon: const Icon(Icons.replay_10),
                            iconSize: 40,
                            onPressed: () {
                              controller.rewind10Seconds();
                            },
                          ),

                          // Play/Pause button
                          IconButton(
                            icon: Icon(
                              controller.videoPlayerController.value.isPlaying
                                  ? Icons.pause
                                  : Icons.play_arrow,
                            ),
                            iconSize: 50,
                            onPressed: () {
                              controller.playOrPause();
                            },
                          ),

                          // Skip +10 seconds
                          IconButton(
                            icon: const Icon(Icons.forward_10),
                            iconSize: 40,
                            onPressed: () {
                              controller.fastForward10Seconds();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              } else {
                // Show a loading indicator while the video is loading
                return const Center(child: CircularProgressIndicator());
              }
            },
          );
        },
      ),
    );
  }
}

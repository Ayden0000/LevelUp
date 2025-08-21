import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/video.model.dart';
import 'package:video_player/video_player.dart';

class WatchTrainingController extends GetxController {
  RxList<VideoModel> videoList = RxList<VideoModel>();
  late VideoPlayerController videoPlayerController;
  late Future<void> initializeVideoPlayerFuture;
  @override
  void onInit() {
    super.onInit();
    fetchVideos();
  }

  void initializeVideo(String videoUrl) {
    videoPlayerController = VideoPlayerController.network(videoUrl);
    initializeVideoPlayerFuture = videoPlayerController.initialize();
    videoPlayerController.setLooping(true);
  }

  void playOrPause() {
    if (videoPlayerController.value.isPlaying) {
      videoPlayerController.pause();
    } else {
      videoPlayerController.play();
    }
    update(); // To refresh the UI
  }

  // Rewind 10 seconds
  void rewind10Seconds() {
    final currentPosition = videoPlayerController.value.position;
    final rewindPosition = currentPosition - const Duration(seconds: 10);
    videoPlayerController.seekTo(rewindPosition);
  }

  // Fast forward 10 seconds
  void fastForward10Seconds() {
    final currentPosition = videoPlayerController.value.position;
    final forwardPosition = currentPosition + const Duration(seconds: 10);
    videoPlayerController.seekTo(forwardPosition);
  }

  Future<void> fetchVideos() async {
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection('uploaded_videos').get();

      var loadedVideos =
          querySnapshot.docs
              .map((doc) => VideoModel.fromDocumentSnapshot(doc))
              .toList();

      videoList.assignAll(loadedVideos); // Update the observable list
    } catch (e) {
      print('Error fetching users: $e');
    }
  }

  @override
  void onClose() {
    videoPlayerController.pause(); // Stop the video playback
    videoPlayerController.dispose();
    super.onClose();
  }
}

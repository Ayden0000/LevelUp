import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/video.model.dart';

class VideoBoardController extends GetxController {
  var videoList = <VideoModel>[].obs;

  @override
  void onReady() {
    super.onReady();
    fetchVideos();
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

  Future<void> deletevideo(VideoModel user) async {
    try {
      await FirebaseFirestore.instance
          .collection('uploaded_videos')
          .doc(user.id)
          .delete();
      videoList.remove(user);
    } catch (e) {
      print('Error deleting user: $e');
    }
  }

  Future<void> editvideo(VideoModel user) async {
    try {
      // Update user data in Firestore
      await FirebaseFirestore.instance
          .collection('uploaded_videos')
          .doc(user.id)
          .update(user.toJson());
      // Optionally, refresh the user list after editing
      fetchVideos();
    } catch (e) {
      print('Error editing user: $e');
    }
  }
}

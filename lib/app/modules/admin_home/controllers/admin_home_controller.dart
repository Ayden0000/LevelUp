import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:levelup/app/modules/pdf_board/controllers/pdf_board_controller.dart';
import 'package:levelup/app/modules/video_board/controllers/video_board_controller.dart';
import 'package:video_player/video_player.dart';

class AdminHomeController extends GetxController {
  //TODO: Implement AdminHomeController

  final CollectionReference _collection = FirebaseFirestore.instance.collection(
    'users',
  );

  final FirebaseAuth _auth = FirebaseAuth.instance;
  var isProfileImageChooseSuccess = false.obs;
  final TextEditingController licensekeyController = TextEditingController();
  final TextEditingController websiteLinkCon = TextEditingController();
  final TextEditingController phoneNumberCon = TextEditingController();
  final TextEditingController privacyCon = TextEditingController();
  final TextEditingController fblinkCon = TextEditingController();

  var username = ''.obs;
  var email = ''.obs;
  var phone = ''.obs;
  var address = ''.obs;
  var role = ''.obs;
  var websitelink = ''.obs;
  var companyphone = ''.obs;
  var facebooklink = ''.obs;
  var privacy = ''.obs;
  var usercount = 0.obs;
  var pdfcount = 0.obs;
  var videocount = 0.obs;
  var bannercount = 0.obs;

  late File thumbnail;

  var profileUrl =
      'https://static.vecteezy.com/system/resources/previews/005/129/844/non_2x/profile-user-icon-isolated-on-white-background-eps10-free-vector.jpg'
          .obs;
  Rx<bool> finished = false.obs;
  final expireOn = ''.obs;

  final Rx<bool> isChecked = true.obs;
  late StreamSubscription<DocumentSnapshot<Map<String, dynamic>>> _subscription;

  HomeController() {
    ever(isChecked, (_) => update());
  }

  @override
  void onInit() async {
    super.onInit();
    await amountCounter("uploaded_videos");
    await amountCounter("uploaded_files");
    await amountCounter("users");
    await amountCounter("images");
    _fetchIsChecked();
    await fetchCompanyDetails();

    isProfileImageChooseSuccess.value = false;
  }

  @override
  void onReady() async {
    super.onReady();

    DocumentSnapshot documentSnapshot =
        await _collection.doc(_auth.currentUser?.uid).get();

    username.value = documentSnapshot.get('username');
    email.value = documentSnapshot.get('email');
    phone.value = documentSnapshot.get('phoneNumber');
    address.value = documentSnapshot.get('address');
    role.value = documentSnapshot.get('role');
    profileUrl.value = documentSnapshot.get('imageUrl');

    var raw = documentSnapshot.get('expireOn').toDate();
    expireOn.value = DateFormat('MMMM d, yyyy').format(raw);
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }

  Future<void> fetchCompanyDetails() async {
    DocumentSnapshot querySnapshot =
        await FirebaseFirestore.instance
            .collection('companyData')
            .doc('nRfbHwogeXlRdmKRo9AO')
            .get();
  }

  Future<void> setFieldWithMerge(String field, dynamic newValue) async {
    try {
      DocumentReference docRef = FirebaseFirestore.instance
          .collection('companyData')
          .doc('nRfbHwogeXlRdmKRo9AO');
      await docRef.set({field: newValue}, SetOptions(merge: true));
      Get.snackbar(
        'Updated',
        'The data has Updated',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFF8E2DE2),
        colorText: Colors.white,
      );

      Get.back(); // Close the dialog
    } catch (e) {
      print("Error setting field value: $e");
    }
  }

  Future<void> changeField(String fieldName, String value) async {
    if (fieldName == 'websiteLink') {
      websitelink.value = value;
    } else if (fieldName == 'phone') {
      companyphone.value = value;
    } else if (fieldName == 'privacy') {
      privacy.value = value;
    } else if (fieldName == 'facebooklink') {
      facebooklink.value = value;
    }

    // Save to GetStorage
    await setFieldWithMerge(fieldName, value);

    Get.snackbar(
      'Updated',
      'The data has been updated',
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFF8E2DE2),
      colorText: Colors.white,
    );

    Get.back(); // Close the dialog
  }

  Future<void> amountCounter(String collectionName) async {
    try {
      // Get the reference to the specified collection
      CollectionReference collectionRef = FirebaseFirestore.instance.collection(
        collectionName,
      );

      // Retrieve all documents in the specified collection
      QuerySnapshot collectionSnap = await collectionRef.get();

      // Return the number of documents in the collection
      int count = collectionSnap.size;

      // You can handle different counts here (e.g., update the correct count variable)
      switch (collectionName) {
        case 'uploaded_videos':
          videocount.value = count;
          break;
        case 'users':
          usercount.value = count;
          break;
        case 'uploaded_files':
          pdfcount.value = count;
          break;
        case 'images':
          bannercount.value = count;
          break;
        default:
          print('Unknown collection name');
      }
    } catch (e) {
      print('Error getting count for $collectionName: $e');
    }
  }

  Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    }
  }

  void _fetchIsChecked() {
    _subscription = FirebaseFirestore.instance
        .collection('buyingUsers')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .snapshots()
        .listen((snapshot) {
          isChecked.value = snapshot.data()?['isChecked'] ?? true;
        });
  }

  File? selectedFile; // Global variable to store the selected file

  Future<void> chooseFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      selectedFile = File(
        result.files.single.path!,
      ); // Store the file in a global variable
      Get.snackbar(
        'PDF File Picked',
        'You have choosen a PDF file!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF8E2DE2),
        colorText: Colors.white,
      );
    } else {
      // User canceled the picker
      print('User canceled or something went wrong');
    }
  }

  Future<void> uploadPDF(String filename) async {
    if (selectedFile != null) {
      try {
        // Create a reference to the storage location
        FirebaseStorage storage = FirebaseStorage.instance;
        String filePath =
            'uploads/${DateTime.now().millisecondsSinceEpoch}.pdf'; // Unique file path
        Reference ref = storage.ref().child(filePath);

        // Upload the file to the reference
        await ref.putFile(selectedFile!);

        // Optionally, get the download URL
        String downloadUrl = await ref.getDownloadURL();

        storeFileData(downloadUrl, filename);
        finished.value = true;
        // Optionally, update UI or do something else after upload
        await amountCounter("uploaded_files");
        // Get an instance of the CartController and add the item to the cart
        Get.find<PdfBoardController>().fetchPdfs();
        Get.back();
      } catch (e) {
        print('Error occurred while uploading file: $e');
      }
    } else {
      Get.snackbar(
        'Error',
        'Please select a file before uploading!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> storeFileData(String downloadUrl, String fileName) async {
    try {
      CollectionReference filesCollection = FirebaseFirestore.instance
          .collection('uploaded_files');

      await filesCollection.add({
        'url': downloadUrl,
        'name': fileName,
        'timestamp': FieldValue.serverTimestamp().toString(),
        // Add any other metadata you want to store
      });
      Get.snackbar(
        'Uploaded',
        'You have successfully uploaded a PDF file!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF8E2DE2),
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error storing file metadata: $e');
    }
  }

  File? pickedVideoFile;
  Duration? videoDuration;

  Future<void> chooseVideoFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp4', 'avi', 'mov', 'mkv'], // Video file formats
    );

    if (result != null) {
      pickedVideoFile = File(result.files.single.path!);
      Get.snackbar(
        'Picked',
        'You have picked a video file!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF8E2DE2),
        colorText: Colors.white,
      );

      // Retrieve the video duration
      videoDuration = await _getVideoDuration(pickedVideoFile!);
      if (videoDuration == null) {
        Get.snackbar(
          'Sorry',
          'Unable to retrieve Video',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } else {
      // User canceled the picker or an error occurred
      print('User canceled or something went wrong');
    }
  }

  Future<Duration?> _getVideoDuration(File file) async {
    VideoPlayerController videoController = VideoPlayerController.file(file);
    await videoController.initialize();
    Duration videoDuration = videoController.value.duration;
    videoController.dispose(); // Make sure to dispose the controller after use
    return videoDuration;
  }

  Future<void> uploadVideo(String filename, String desc) async {
    if (pickedVideoFile == null || videoDuration == null) {
      Get.snackbar(
        'Error',
        'No video selected for upload',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      // Create a reference to the storage location for the video
      FirebaseStorage storage = FirebaseStorage.instance;
      String filePath =
          'uploads/videos/$filename'; // Change the path for videos
      Reference ref = storage.ref().child(filePath);

      // Upload the file to the reference (this can take time for large files)
      await ref.putFile(pickedVideoFile!);

      // Get the download URL after upload
      String downloadUrl = await ref.getDownloadURL();
      var thumbnailfile = await uploadThumbnailImage(thumbnail);

      Get.snackbar(
        'Video Uploaded',
        'Your video has been uploaded successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF8E2DE2),
        colorText: Colors.white,
      );

      // Store the file metadata in Firestore
      await storeVideoMetadata(
        downloadUrl,
        filename,
        videoDuration!.inSeconds,
        desc,
        thumbnailfile,
      );
      finished.value = true;
      Get.find<VideoBoardController>().fetchVideos();
      Get.back();
    } catch (e) {
      print('Error occurred while uploading video: $e');
    }
  }

  Future<void> chooseThumbnailImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      thumbnail = File(result.files.single.path!);
      isProfileImageChooseSuccess.value = true;
      Get.snackbar(
        'Thumbnail Image Choosen',
        'Your Thumbnail for video has choosen!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF8E2DE2),
        colorText: Colors.white,
      );
    } else {
      // User canceled the picker
      Get.snackbar("Cancel", "No Image");
    }
  }

  Future<String> uploadThumbnailImage(File imageFile) async {
    FirebaseStorage storage = FirebaseStorage.instance;
    Reference storageRef = storage.ref();
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    Reference imageRef = storageRef.child('uploads/thumbnails/$fileName');

    UploadTask uploadTask = imageRef.putFile(imageFile);
    TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);

    String imageUrl = await taskSnapshot.ref.getDownloadURL();
    return imageUrl;
  }

  Future<void> storeVideoMetadata(
    String downloadUrl,
    String fileName,
    int videoDuration,
    String desc,
    String thumbnail,
  ) async {
    try {
      CollectionReference videosCollection = FirebaseFirestore.instance
          .collection('uploaded_videos');

      await videosCollection.add({
        'url': downloadUrl,
        'name': fileName,
        'desc': desc,
        'thumbnail': thumbnail,
        'timestamp': FieldValue.serverTimestamp(), // Store server timestamp
        'duration': videoDuration, // Store the video duration in seconds
        // Add any other metadata (file size, etc.)
      });
      finished.value = true;
      await amountCounter("uploaded_videos");
    } catch (e) {
      print('Error storing video metadata: $e');
    }
  }

  Future<void> editWebsiteAddress() async {}

  Future<void> editFacebookPageAddress() async {}
}

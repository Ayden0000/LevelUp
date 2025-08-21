import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/banner_model.dart';

class BannerController extends GetxController {
  var bannerList = <BannerModel>[].obs;
  var isProfileImageChooseSuccess = false.obs;
  late File file;
  // Variables to hold the existing image data
  String? existingImageUrl; // Store the URL of the existing image
  String?
  existingImageId; // Store the document ID of the existing image in Firestore

  @override
  void onReady() {
    super.onReady();
    fetchbanners();
    isProfileImageChooseSuccess.value = false;
  }

  // Function to choose an image from File Picker
  Future<void> editImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      file = File(result.files.single.path!);
      isProfileImageChooseSuccess.value = true;

      // Call the function to replace the existing image
      await replaceImage(file);
    } else {
      // User canceled the picker
      Get.snackbar("Cancel", "No Image");
    }
  }

  // Function to replace the existing image in Firebase Storage
  Future<void> replaceImage(File newImageFile) async {
    try {
      // Initialize Firebase Storage
      FirebaseStorage storage = FirebaseStorage.instance;

      // Delete the existing image if it exists
      if (existingImageUrl != null) {
        final ref = storage.refFromURL(existingImageUrl!);
        await ref.delete();
      }

      // Upload the new image
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference storageRef = storage.ref().child(
        'images/$fileName',
      ); // Save in "images" folder

      // Upload image file to Firebase Storage
      UploadTask uploadTask = storageRef.putFile(newImageFile);
      TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);

      // Get the new image URL
      String newImageUrl = await taskSnapshot.ref.getDownloadURL();

      // Update Firestore with the new image URL
      await FirebaseFirestore.instance
          .collection('images')
          .doc(existingImageId)
          .update({
            'imageUrl': newImageUrl,
            'timestamp': DateTime.now(),
            // Add any other metadata as needed
          });

      Get.snackbar(
        'Image has been updated',
        'Congrats, your image has been replaced!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.purple,
        colorText: Colors.white,
      );

      await fetchbanners(); // Fetch updated banners
    } catch (e) {
      print('Error replacing image: $e');
    }
  }

  Future<void> fetchbanners() async {
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection('images').get();

      var loadedbanners =
          querySnapshot.docs
              .map((doc) => BannerModel.fromDocumentSnapshot(doc))
              .toList();

      bannerList.assignAll(loadedbanners); // Update the observable list
    } catch (e) {
      print('Error fetching banners: $e');
    }
  }

  Future<void> fetchandsetbanners(BannerModel banner) async {
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection('images').get();

      var loadedbanners =
          querySnapshot.docs
              .map((doc) => BannerModel.fromDocumentSnapshot(doc))
              .toList();

      bannerList.assignAll(loadedbanners); // Update the observable list

      // Set existingImageUrl and existingImageId for the first banner or selected banner
      if (bannerList.isNotEmpty) {
        existingImageUrl =
            banner.imageUrl; // Update as needed for specific banner
        existingImageId =
            banner.id; // Assuming the BannerModel has an 'id' field
      }
    } catch (e) {
      print('Error fetching banners: $e');
    }
  }

  Future<void> deletebanner(BannerModel banner) async {
    try {
      await FirebaseFirestore.instance
          .collection('images')
          .doc(banner.id)
          .delete();
      bannerList.remove(banner);
    } catch (e) {
      print('Error deleting banner: $e');
    }
  }

  // Function to choose an image from File Picker
  Future<void> chooseImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      file = File(result.files.single.path!);
      isProfileImageChooseSuccess.value = true;
      await uploadImage(file);
    } else {
      // User canceled the picker
      Get.snackbar("Cancel", "No Image");
    }
  }

  // Function to upload the selected image to Firebase Storage and save its metadata in Firestore
  Future<void> uploadImage(File imageFile) async {
    try {
      if (isProfileImageChooseSuccess.value) {
        // Initialize Firebase Storage
        FirebaseStorage storage = FirebaseStorage.instance;
        String fileName = DateTime.now().millisecondsSinceEpoch.toString();
        Reference storageRef = storage.ref().child(
          'images/$fileName',
        ); // Save in "images" folder

        // Upload image file to Firebase Storage
        UploadTask uploadTask = storageRef.putFile(imageFile);
        TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);

        // Get the image URL
        String imageUrl = await taskSnapshot.ref.getDownloadURL();

        // Save image metadata to Firestore with auto-generated ID

        await FirebaseFirestore.instance.collection('images').add({
          'imageUrl': imageUrl,
          'timestamp': DateTime.now(),
          // You can add more metadata if needed
        });
        Get.snackbar(
          'Image has been uploaded',
          'Congrats, your image is now uploaded!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.purple,
          colorText: Colors.white,
        );
        await fetchbanners();
      } else {
        Get.snackbar(
          'Image picking failed',
          'Sorry, the image is not picked!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('Error uploading image: $e');
    }
  }
}

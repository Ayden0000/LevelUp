import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/bottom_sheet/gf_bottom_sheet.dart';
import 'package:intl/intl.dart';
import 'package:levelup/app/data/sendNotificationHandler.dart';
import 'package:levelup/app/data/string_consts.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeController extends GetxController {
  String phoneNumber =
      StringConsts.phone; // Replace with your desired phone number

  GFBottomSheetController bottomSheetController = GFBottomSheetController();
  var imageList =
      [
        // "https://cdn.pixabay.com/photo/2017/12/03/18/04/christmas-balls-2995437_960_720.jpg",
        // "https://cdn.pixabay.com/photo/2017/12/13/00/23/christmas-3015776_960_720.jpg",
        // "https://cdn.pixabay.com/photo/2019/12/19/10/55/christmas-market-4705877_960_720.jpg",
        // "https://cdn.pixabay.com/photo/2019/12/20/00/03/road-4707345_960_720.jpg",
        // "https://cdn.pixabay.com/photo/2019/12/22/04/18/x-mas-4711785__340.jpg",
        // "https://cdn.pixabay.com/photo/2016/11/22/07/09/spruce-1848543__340.jpg"
      ].obs;

  final CollectionReference _collection = FirebaseFirestore.instance.collection(
    'users',
  );

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final TextEditingController licensekeyController = TextEditingController();

  var username = ''.obs;
  var email = ''.obs;
  var phone = ''.obs;
  var address = ''.obs;
  var role = ''.obs;
  var profileUrl = ''.obs;
  var companyphone = ''.obs;
  var facebooklink = ''.obs;
  var privacy = ''.obs;
  var websitelink = ''.obs;
  var goDarkMode = false.obs;
  final expireOn = ''.obs;

  final Rx<bool> isChecked = true.obs;
  final Rx<bool> isLoading = true.obs;
  late StreamSubscription<DocumentSnapshot<Map<String, dynamic>>> _subscription;

  HomeController() {
    ever(isChecked, (_) => update());
  }

  @override
  void onInit() async {
    super.onInit();
    _fetchIsChecked();

    await retrieveAllImages("images");

    await fetchCompanyDetails();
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

    facebooklink.value = querySnapshot.get('facebooklink');
    websitelink.value = querySnapshot.get('websiteLink');
    companyphone.value = querySnapshot.get('phone');
    privacy.value = querySnapshot.get('privacypolicylink');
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

  // Toggle between dark and light mode
  void toggleDarkMode() {
    goDarkMode.value = !goDarkMode.value;
    Get.isDarkMode
        ? Get.changeTheme(ThemeData.light())
        : Get.changeTheme(ThemeData.dark());
  }

  Future<void> retrieveAllImages(String collectionId) async {
    try {
      // Get all documents from the specified collection
      isLoading.value = true;
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection(collectionId).get();

      // Extract the 'imageUrl' field from each document and return as a list
      List<String> imageUrls =
          snapshot.docs.map((doc) => doc['imageUrl'] as String).toList();

      imageList.value = imageUrls;
      isLoading.value = false;
    } catch (e) {
      print('Error retrieving images: $e');
    }
  }

  Future<void> makePhoneCall(String phonenumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phonenumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $phonenumber';
    }
  }

  void goToWebsite() async {
    Uri url = Uri.parse(websitelink.value);

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      Get.snackbar(
        'Cannot open the website',
        'Something wrong with Internet Connection or the app!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void gotoFacebook() async {
    Uri url = Uri.parse(facebooklink.value);

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      Get.snackbar(
        'Cannot open the website',
        'Something wrong with Internet Connection or the app!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void gotoPrivacy() async {
    Uri url = Uri.parse(privacy.value);

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      Get.snackbar(
        'Cannot open the website',
        'Something wrong with Internet Connection or the app!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> deleteUser() async {
    try {
      // Get the current user's UID
      String uid = FirebaseAuth.instance.currentUser!.uid;

      // Delete user data from Firestore
      await FirebaseFirestore.instance.collection('users').doc(uid).delete();

      // Delete user account from Firebase Authentication
      await FirebaseAuth.instance.currentUser!.delete();
      Get.snackbar(
        'Deleted',
        'The user account has been deleted!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (e) {
      if (e is FirebaseAuthException && e.code == 'requires-recent-login') {
        print('Error: User needs to re-authenticate before account deletion.');
        // Handle re-authentication here if needed
      } else {
        print('Error deleting user: $e');
      }
    }
  }
}

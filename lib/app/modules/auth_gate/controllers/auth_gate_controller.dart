import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthGateController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  var isLoading = false.obs;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  @override
  void onInit() {
    super.onInit();
    checkAuthentication();
  }

  checkAuthentication() {
    isLoading.value = true; // Show loading while checking authentication
    authStateChanges.listen((User? user) {
      if (user == null) {
        Get.offNamed('/login');
        isLoading.value = false; // Stop loading after the check
      } else {
        String userId = user.uid;
        DocumentReference userDocRef = FirebaseFirestore.instance
            .collection('users')
            .doc(userId);

        userDocRef
            .get()
            .then((DocumentSnapshot userDoc) {
              if (userDoc.exists) {
                Map<String, dynamic>? userData =
                    userDoc.data() as Map<String, dynamic>?;
                if (userData != null) {
                  if (userData['role'] == 'admin') {
                    Get.offAllNamed('/admin-home');
                  } else if (userData['role'] == 'premium') {
                    Get.offAllNamed('/premium');
                  } else {
                    Get.offAllNamed('/home');
                  }
                }
              } else {
                print('User document does not exist');
                Get.offNamed('/login');
              }
            })
            .catchError((error) {
              print('Error getting user document: $error');
            });
      }
    });
  }
}

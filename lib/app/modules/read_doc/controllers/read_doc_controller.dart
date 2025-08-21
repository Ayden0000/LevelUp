import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/pdf_model.dart';

class ReadDocController extends GetxController {
  // List to hold PDF data
  var pdfList = <PdfModel>[].obs;

  @override
  void onInit() {
    fetchPdfs(); // Fetch PDFs on controller initialization
    super.onInit();
  }

  Future<void> fetchPdfs() async {
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection('uploaded_files').get();

      var loadedVideos =
          querySnapshot.docs
              .map((doc) => PdfModel.fromDocumentSnapshot(doc))
              .toList();

      pdfList.assignAll(loadedVideos); // Update the observable list
    } catch (e) {
      print('Error fetching users: $e');
    }
  }
}

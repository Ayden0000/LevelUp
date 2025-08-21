import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/pdf_model.dart';

class PdfBoardController extends GetxController {
  //TODO: Implement PdfBoardController
  var pdfList = <PdfModel>[].obs;

  @override
  void onReady() {
    super.onReady();
    fetchPdfs();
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
      print('Error fetching pdfs: $e');
    }
  }

  Future<void> deletePdf(PdfModel pdf) async {
    try {
      await FirebaseFirestore.instance
          .collection('uploaded_files')
          .doc(pdf.id)
          .delete();
      pdfList.remove(pdf);
    } catch (e) {
      print('Error deleting pdf: $e');
    }
  }

  Future<void> editPdf(PdfModel pdf) async {
    try {
      // Update user data in Firestore
      await FirebaseFirestore.instance
          .collection('uploaded_files')
          .doc(pdf.id)
          .update(pdf.toJson());
      // Optionally, refresh the user list after editing
      fetchPdfs();
    } catch (e) {
      print('Error editing user: $e');
    }
  }
}

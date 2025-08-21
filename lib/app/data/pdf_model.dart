import 'package:cloud_firestore/cloud_firestore.dart';

class PdfModel {
  String id;
  String name;
  String url;

  PdfModel({required this.id, required this.name, required this.url});

  factory PdfModel.fromDocumentSnapshot(DocumentSnapshot doc) {
    return PdfModel(
      id: doc.id,
      name: doc['name'],
      url: doc['url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': url,
    };
  }
}

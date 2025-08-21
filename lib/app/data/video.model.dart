import 'package:cloud_firestore/cloud_firestore.dart';

class VideoModel {
  String id;
  String name;
  String desc;
  String url;
  String thumbnail;
  int duration;

  VideoModel({
    required this.id,
    required this.name,
    required this.url,
    required this.thumbnail,
    required this.duration,
    required this.desc,
  });

  factory VideoModel.fromDocumentSnapshot(DocumentSnapshot doc) {
    return VideoModel(
      id: doc.id,
      name: doc['name'],
      url: doc['url'],
      duration: doc['duration'],
      desc: doc['desc'],
      thumbnail: doc['thumbnail'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'desc': desc,
    };
  }
}

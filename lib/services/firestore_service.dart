import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getStories() {
    return _db
        .collection('stories')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot> getChapters(String storyId) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .orderBy('chapterNumber')
        .snapshots();
  }
}

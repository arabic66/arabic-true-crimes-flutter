import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/story_model.dart';

class FirestoreService {
  final CollectionReference _storiesRef =
      FirebaseFirestore.instance.collection('stories');

  Stream<List<CrimeStory>> getStoriesStream() {
    return _storiesRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return CrimeStory.fromMap(doc.id, data);
      }).toList();
    });
  }
}

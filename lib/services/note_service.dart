import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/note_model.dart';

class NoteService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get userId => _auth.currentUser!.uid;

  CollectionReference get _noteRef =>
      _db.collection('users').doc(userId).collection('notes');

  Future<void> addNote(String title, String content) async {
    await _noteRef.add({
      'title': title,
      'content': content,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<List<Note>> getNotes() {
    return _noteRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((e) => Note.fromDoc(e)).toList());
  }

  Future<void> updateNote(String id, String title, String content) async {
    await _noteRef.doc(id).update({
      'title': title,
      'content': content,
    });
  }

  Future<void> deleteNote(String id) async {
    await _noteRef.doc(id).delete();
  }
}

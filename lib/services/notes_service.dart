import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/note.dart';

class NotesService {
  NotesService(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _notesRef(String uid) {
    return _db.collection('users').doc(uid).collection('notes');
  }

  Stream<List<Note>> watchNotes(String uid) {
    return _notesRef(uid)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Note.fromDoc).toList());
  }

  Future<void> createNote({
    required String uid,
    required String title,
    required String body,
  }) async {
    await _notesRef(uid).add({
      'title': title,
      'body': body,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateNote({
    required String uid,
    required String noteId,
    required String title,
    required String body,
  }) async {
    await _notesRef(uid).doc(noteId).update({
      'title': title,
      'body': body,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteNote({
    required String uid,
    required String noteId,
  }) async {
    await _notesRef(uid).doc(noteId).delete();
  }
}

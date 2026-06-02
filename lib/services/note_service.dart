import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NoteService {
  // A reference to the top-level "notes" collection.
  final _notesRef = FirebaseFirestore.instance.collection('notes');

  // The current user's id. Used to tag and filter notes.
  String get _uid => FirebaseAuth.instance.currentUser!.uid;

  // READ: a live stream of THIS user's notes, newest first.
  Stream<QuerySnapshot<Map<String, dynamic>>> myNotes() {
    return _notesRef
        .where('ownerId', isEqualTo: _uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // CREATE: add a new note owned by the current user.
  Future<void> addNote(String text) {
    return _notesRef.add({
      'text': text,
      'ownerId': _uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // UPDATE: change the text of an existing note.
  // We only touch 'text' — ownerId and createdAt stay as they were.
  Future<void> updateNote(String docId, String text) {
    return _notesRef.doc(docId).update({'text': text});
  }

  // DELETE: remove a note by its document id.
  Future<void> deleteNote(String docId) {
    return _notesRef.doc(docId).delete();
  }
}
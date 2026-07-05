import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/note_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final String _collectionName = 'notes';

  Future<void> addNote(NoteModel note) async {
    try {
      await _firestore
          .collection(_collectionName)
          .add(note.toJson());
    } catch (e) {
      throw Exception('Failed to add note: $e');
    }
  }

  Stream<List<NoteModel>> getNotes() {
    return _firestore
        .collection(_collectionName)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return NoteModel.fromJson(
          doc.data(),
          doc.id,
        );
      }).toList();
    });
  }

  Future<void> updateNote(NoteModel note) async {
    try {
      await _firestore
          .collection(_collectionName)
          .doc(note.id)
          .update(note.toJson());
    } catch (e) {
      throw Exception('Failed to update note: $e');
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      await _firestore
          .collection(_collectionName)
          .doc(id)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete note: $e');
    }
  }
}
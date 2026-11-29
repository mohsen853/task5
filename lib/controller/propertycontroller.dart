import 'package:cloud_firestore/cloud_firestore.dart';

class PropertyController {
  final CollectionReference properties =
      FirebaseFirestore.instance.collection('properties');

  Future<void> addProperty(Map<String, dynamic> data) async {
    try {
      await properties.add(data);
    } catch (e) {
      throw Exception("Add property failed: $e");
    }
  }

  Future<void> updateProperty(String docId, Map<String, dynamic> data) async {
    try {
      await properties.doc(docId).update(data);
    } catch (e) {
      throw Exception("Update property failed: $e");
    }
  }

  Future<void> deleteProperty(String docId) async {
    try {
      await properties.doc(docId).delete();
    } catch (e) {
      throw Exception("Delete property failed: $e");
    }
  }

  Stream<QuerySnapshot> getProperties() {
    return properties.orderBy('createdAt', descending: true).snapshots();
  }
}
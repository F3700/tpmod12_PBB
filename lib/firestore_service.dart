import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  Future<void> addUser(String title, String desc) {
    return users.add({
      'title': title,
      'desc': desc,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  Stream<QuerySnapshot> getUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> updateUser(String id, String title, String desc) {
    return users.doc(id).update({
      'title': title,
      'desc': desc,
    });
  }

  Future<void> deleteUser(String id) {
    return users.doc(id).delete();
  }
}

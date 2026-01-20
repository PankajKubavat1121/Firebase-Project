import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_project/models/user_firestore_model.dart';

class FireStoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> addUser(UserFireStoreModel user) {
    return _db.collection('users').doc(user.id).set(user.toJson());
  }

  Stream<List<UserFireStoreModel>> getUsers() {
    return _db.collection('users').snapshots().map((snapshot) => snapshot.docs.map((doc) => UserFireStoreModel.fromJson(doc.data(), doc.id)).toList());
  }
}

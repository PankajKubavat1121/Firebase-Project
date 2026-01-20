import 'package:firebase_project/core/services/firestore_service.dart';
import 'package:firebase_project/models/user_firestore_model.dart';

class UserRepository {
  final FireStoreService _service;

    UserRepository(this._service);

  Future<void> addUser(UserFireStoreModel user) {
    return _service.addUser(user);
  }

  Stream<List<UserFireStoreModel>> getUsers() {
    return _service.getUsers();
  }
}

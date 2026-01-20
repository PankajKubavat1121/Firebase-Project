import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/core/services/firebase_auth_service.dart';
import 'package:firebase_project/models/user_model.dart';

class AuthRepository {
  final FirebaseAuthService _service;

  AuthRepository(this._service);

  Future<UserModel?> login({required String email, required String password}) async {
    User? user = await _service.login(email: email, password: password);
    if (user == null) {
      return null;
    }
    return UserModel(uid: user.uid, email: user.email ?? '');
  }

  Future<UserModel?> register({required String email, required String password}) async {
    User? user = await _service.register(email: email, password: password);
    if (user == null) return null;

    return UserModel(uid: user.uid, email: user.email ?? '');
  }

  Future<void> logout() async {
    await _service.logout();
  }
}

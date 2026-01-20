
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/core/services/firebase_anonymous_auth_service.dart';

class AnonymousAuthRepository {
  final FirebaseAnonymousAuthService _service;

  AnonymousAuthRepository(this._service);

  Future<User> loginAsGuest(){
    return _service.signInAnonymously();
  }

  Future<void> logout() => _service.logout();
}


import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAnonymousAuthService{

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User> signInAnonymously()async{
    final credential = await _auth.signInAnonymously();
    return credential.user!;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
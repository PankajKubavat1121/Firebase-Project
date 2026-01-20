import 'package:firebase_auth/firebase_auth.dart';

class FirebasePhoneAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> sendOtp({required String phone, required Function(String verificationId) onCodeSent, required Function(String error) onError}) async {
    await _auth.verifyPhoneNumber(
      verificationCompleted: (phoneAuthCredential) async {
        await _auth.signInWithCredential(phoneAuthCredential);
      },
      timeout: const Duration(seconds: 60),
      phoneNumber: phone,
      verificationFailed: (error) {
        onError(error.message ?? "Verification failed");
      },
      codeSent: (verificationId, forceResendingToken) {
        onCodeSent(verificationId);
      },
      codeAutoRetrievalTimeout: (verificationId) {},
    );
  }

  Future<User> verifyOtp({required String verificationId, required String otp}) async {
    final credential = PhoneAuthProvider.credential(verificationId: verificationId, smsCode: otp);
    final result = await _auth.signInWithCredential(credential);
    return result.user!;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}

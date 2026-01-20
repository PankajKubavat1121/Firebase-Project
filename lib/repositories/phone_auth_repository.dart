import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/core/services/firebase_phone_auth_service.dart';

class PhoneAuthRepository {
  final FirebasePhoneAuthService _service;

  PhoneAuthRepository(this._service);

  Future<void> sendOtp({required String phone, required Function(String verificationId) onCodeSent, required Function(String error) onError}) async {
    return _service.sendOtp(phone: phone, onCodeSent: onCodeSent, onError: onError);
  }

  Future<User> verifyOtp({required String verificationId, required String otp}) async {
    return _service.verifyOtp(verificationId: verificationId, otp: otp);
  }

  Future<void> logout() async {
    await _service.logout();
  }
}

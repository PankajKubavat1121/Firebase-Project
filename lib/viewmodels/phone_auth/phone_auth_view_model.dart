import 'package:firebase_project/repositories/phone_auth_repository.dart';
import 'package:firebase_project/viewmodels/phone_auth/phone_auth_provider.dart';
import 'package:firebase_project/viewmodels/phone_auth/phone_auth_state.dart';
import 'package:flutter_riverpod/legacy.dart';

final phoneAuthViewModelProvider = StateNotifierProvider<PhoneAuthViewModel, PhoneAuthState>((ref) => PhoneAuthViewModel(ref.read(phoneAuthRepositoryProvider)));

class PhoneAuthViewModel extends StateNotifier<PhoneAuthState> {
  final PhoneAuthRepository _repository;

  PhoneAuthViewModel(this._repository) : super(PhoneAuthState());

  void sendOtp(String phone) {
    state = state.copyWith(isLoading: true, error: null);

    _repository.sendOtp(
      phone: phone,
      onCodeSent: (verificationId) {
        state = state.copyWith(verificationId: verificationId, isLoading: false, successMessage: "OTP sent");
      },
      onError: (error) {
        state = state.copyWith(error: error, isLoading: false);
      },
    );
  }

  Future<void> verifyOtp(String otp) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await _repository.verifyOtp(verificationId: state.verificationId!, otp: otp);
      state = state.copyWith(user: user, isLoading: false, successMessage: "Login successful");
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }
}

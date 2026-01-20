import 'package:firebase_auth/firebase_auth.dart';

class PhoneAuthState {
  final bool isLoading;
  final String? verificationId;
  final User? user;
  final String? error;
  final String? successMessage;

  PhoneAuthState({this.isLoading = false, this.verificationId, this.user, this.error, this.successMessage});

  PhoneAuthState copyWith({bool? isLoading, String? verificationId, User? user, String? error, String? successMessage}) {
    return PhoneAuthState(verificationId: verificationId ?? this.verificationId, isLoading: isLoading ?? this.isLoading, user: user ?? this.user, error: error, successMessage: successMessage);
  }
}

import '../../models/user_model.dart';

class AuthState {
  final bool isLoading;
  final UserModel? user;
  final String? successMessage;
  final String? error;

  AuthState({this.isLoading = false, this.user, this.error,this.successMessage});

  AuthState copyWith({bool? isLoading, UserModel? user, String? error,String? successMessage}) {
    return AuthState(isLoading: isLoading ?? this.isLoading, error: error, user: user,successMessage: successMessage);
  }
}

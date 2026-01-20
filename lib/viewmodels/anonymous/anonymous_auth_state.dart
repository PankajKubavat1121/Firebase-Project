import 'package:firebase_auth/firebase_auth.dart';

class AnonymousAuthState {
  final bool isLoading;
  final User? user;
  final String? error;

  AnonymousAuthState({this.isLoading = false, this.user, this.error});

  AnonymousAuthState copyWith({bool? isLoading, User? user, String? error}) {
    return AnonymousAuthState(isLoading: isLoading ?? this.isLoading, user: user ?? this.user, error: error);
  }
}

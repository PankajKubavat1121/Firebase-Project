import 'package:firebase_project/viewmodels/auth/auth_state.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../repositories/auth_repository.dart';
import 'auth_providers.dart';

final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>((ref) => AuthViewModel(ref.read(authRepositoryProvider)));


class AuthViewModel extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthViewModel(this._repository) : super(AuthState());

  Future<void> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, error: null,successMessage: null);

    try {
      final user = await _repository.login(email: email, password: password);
      state = state.copyWith(user: user, isLoading: false,successMessage: "Login successful");
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> register(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null,successMessage: null,);

    try {
      final user = await _repository.register(email: email, password: password);
      state = state.copyWith(user: user, isLoading: false,successMessage: "Registration successful",);
          } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    state = AuthState(successMessage: "Logged out successfully");
  }
}

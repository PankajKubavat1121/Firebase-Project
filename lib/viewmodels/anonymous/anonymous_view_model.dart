

import 'package:firebase_project/repositories/anonymous_auth_repository.dart';
import 'package:firebase_project/viewmodels/anonymous/anonymous_auth_state.dart';
import 'package:firebase_project/viewmodels/anonymous/anonymous_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final anonymousAuthViewModelProvider = StateNotifierProvider<AnonymousAuthViewModel, AnonymousAuthState>((ref) => AnonymousAuthViewModel(ref.read(anonymousAuthRepositoryProvider)));

class AnonymousAuthViewModel extends StateNotifier<AnonymousAuthState>{

  final AnonymousAuthRepository _repository;

  AnonymousAuthViewModel(this._repository) : super(AnonymousAuthState());

  Future<void> loginAsGuest() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final user = await _repository.loginAsGuest();
      state = state.copyWith(user: user, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

}
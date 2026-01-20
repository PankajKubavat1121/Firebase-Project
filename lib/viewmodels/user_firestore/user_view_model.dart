import 'package:firebase_project/models/user_firestore_model.dart';
import 'package:firebase_project/repositories/user_repository.dart';
import 'package:firebase_project/viewmodels/user_firestore/user_provider.dart';
import 'package:firebase_project/viewmodels/user_firestore/user_state.dart';
import 'package:flutter_riverpod/legacy.dart';

final userViewModelProvider = StateNotifierProvider<UserViewModel, UserState>((ref) {
  return UserViewModel(ref.read(userRepositoryProvider));
});

class UserViewModel extends StateNotifier<UserState> {
  final UserRepository _repo;

  UserViewModel(this._repo) : super(UserState()) {
    loadUser();
  }

  void loadUser() {
   state = state.copyWith(isLoading: true);
    _repo.getUsers().listen((users) {
      state = state.copyWith(users: users, isLoading: false);
    });
  }

  Future<void> addUser({required String name, required String email}) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final user = UserFireStoreModel(id: DateTime.now().microsecondsSinceEpoch.toString(), name: name, email: email);
      await _repo.addUser(user);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

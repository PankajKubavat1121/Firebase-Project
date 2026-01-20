import 'package:firebase_project/models/user_realtime_model.dart';
import 'package:firebase_project/repositories/user_realtime_repository.dart';
import 'package:firebase_project/viewmodels/user_realtime_db/user_realtime_provider.dart';
import 'package:firebase_project/viewmodels/user_realtime_db/user_realtime_state.dart';
import 'package:flutter_riverpod/legacy.dart';

final userRealtimeViewModelProvider = StateNotifierProvider<UserRealtimeViewModel, UserRealtimeState>((ref) {
  return UserRealtimeViewModel(ref.read(userRealtimeRepositoryProvider));
});

class UserRealtimeViewModel extends StateNotifier<UserRealtimeState> {
  final UserRealtimeRepository _repository;

  UserRealtimeViewModel(this._repository) : super(UserRealtimeState()) {
    loadUser();
  }

  void loadUser() {
    state = state.copyWith(isLoading: true);

    _repository.getUsers().listen((users) {
      state = state.copyWith(users: users, isLoading: false);
    });
  }

  Future<void> addUser({required String name, required String email}) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final user = UserRealtimeModel(id: DateTime.now().millisecondsSinceEpoch.toString(), name: name, email: email);
      await _repository.addUser(user);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

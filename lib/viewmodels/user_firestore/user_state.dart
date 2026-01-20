
import 'package:firebase_project/models/user_firestore_model.dart';

class UserState{

  final bool isLoading;
  final List<UserFireStoreModel> users;
  final String? error;

  UserState({this.isLoading = false, this.users = const [], this.error});

  UserState copyWith({
    bool? isLoading,
    List<UserFireStoreModel>? users,
    String? error,
  }) {
    return UserState(
      isLoading: isLoading ?? this.isLoading,
      users: users ?? this.users,
      error: error ?? this.error,
    );
  }
}
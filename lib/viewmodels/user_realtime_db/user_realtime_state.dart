import 'package:firebase_project/models/user_realtime_model.dart';

class UserRealtimeState {
  final bool isLoading;
  final List<UserRealtimeModel> users;
  final String? error;

  UserRealtimeState({this.isLoading = false, this.users = const [], this.error});

  UserRealtimeState copyWith({bool? isLoading, List<UserRealtimeModel>? users, String? error}) {
    return UserRealtimeState(isLoading: isLoading ?? this.isLoading, users: users ?? this.users, error: error ?? this.error);
  }
}

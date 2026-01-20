import 'package:firebase_project/core/services/realtime_db_service.dart';
import 'package:firebase_project/models/user_realtime_model.dart';

class UserRealtimeRepository {
  final RealtimeDbServices _services;

  UserRealtimeRepository(this._services);

  Future<void> addUser(UserRealtimeModel user) {
    return _services.addUser(user);
  }

  Stream<List<UserRealtimeModel>> getUsers() {
    return _services.getUsers();
  }
}

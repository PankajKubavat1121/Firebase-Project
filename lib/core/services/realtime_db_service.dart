import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_project/models/user_realtime_model.dart';

class RealtimeDbServices {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  Future<void> addUser(UserRealtimeModel user) async {
    await _db.child('users').child(user.id).set(user.toJson());
  }

  Stream<List<UserRealtimeModel>> getUsers() {
    return _db.child('users').onValue.map((event) {
      final data = event.snapshot.value as Map?;
      if (data == null) return [];

      return data.entries.map((e) {
        return UserRealtimeModel.fromJson(e.key, e.value);
      }).toList();
    });
  }
}

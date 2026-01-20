class UserRealtimeModel {
  final String id;
  final String name;
  final String email;

  UserRealtimeModel({required this.id, required this.name, required this.email});

  factory UserRealtimeModel.fromJson(String id,Map<String, dynamic> map) {
    return UserRealtimeModel(id: id, name: map['name'], email: map['email']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email};
  }
}

class UserFireStoreModel {
  final String id;
  final String name;
  final String email;

  UserFireStoreModel({required this.id, required this.name, required this.email});

  factory UserFireStoreModel.fromJson(Map<String, dynamic> json, String id) {
    return UserFireStoreModel(id: id, name: json['name'], email: json['email']);
  }

  Map<String, dynamic> toJson() => {'name': name, 'email': email};
}

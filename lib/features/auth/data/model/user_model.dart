// lib/features/auth/model/user_model.dart
class User {
  final String id;
  final String name;
  final String email;
  final String token;

  User({required this.id, required this.name, required this.email, required this.token});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["_id"] ?? json["id"],
      name: json["name"],
      email: json["email"],
      token: json["token"],
    );
  }
}

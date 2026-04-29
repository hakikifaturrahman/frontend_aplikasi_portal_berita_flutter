// User Model
class AppUser {
  final int id;
  final String firebaseUid;
  final String email;
  final String name;
  final String? avatar;
  final DateTime createdAt;

  AppUser({
    required this.id,
    required this.firebaseUid,
    required this.email,
    required this.name,
    this.avatar,
    required this.createdAt,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'],
      firebaseUid: json['firebase_uid'],
      email: json['email'],
      name: json['name'],
      avatar: json['avatar'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firebase_uid': firebaseUid,
      'email': email,
      'name': name,
      'avatar': avatar,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

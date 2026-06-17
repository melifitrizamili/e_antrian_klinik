class UserModel {
  final String id;
  final String username;
  final String password;
  final String role;
  final String nik;

  UserModel({
    required this.id,
    required this.username,
    required this.password,
    required this.role,
    required this.nik,
  });

  UserModel copyWith({
    String? id,
    String? username,
    String? password,
    String? role,
    String? nik,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      password: password ?? this.password,
      role: role ?? this.role,
      nik: nik ?? this.nik,
    );
  }
}

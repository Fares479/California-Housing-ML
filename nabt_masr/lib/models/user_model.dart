import 'dart:convert';

enum UserRole { worker, manager }

class UserModel {
  final String name;
  final String password;
  final UserRole role;
  final String? unitCode; // Only for workers

  UserModel({
    required this.name,
    required this.password,
    required this.role,
    this.unitCode,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'password': password,
      'role': role.toString(),
      'unitCode': unitCode,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] ?? '',
      password: map['password'] ?? '',
      role: map['role'].toString().contains('worker')
          ? UserRole.worker
          : UserRole.manager,
      unitCode: map['unitCode'],
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source));

  UserModel copyWith({
    String? name,
    String? password,
    UserRole? role,
    String? unitCode,
  }) {
    return UserModel(
      name: name ?? this.name,
      password: password ?? this.password,
      role: role ?? this.role,
      unitCode: unitCode ?? this.unitCode,
    );
  }
}

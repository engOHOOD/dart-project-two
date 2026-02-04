class UserModel {
  final String id;
  final String name;
  final String email;
  final String password;
  final String role;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  Map<String, Object?> toJson() {
    return {
      "id": id,
      "role": role,
      "name": name,
      "email": email,
      "password": password,
    };
  }

  toView() {
    print("""ID: $id
Name: $name
Role: $role
Email: $email""");
  }
}

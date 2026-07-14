class User {
  int? id;
  String name;
  String username;
  String password;
  String createdAt;

  User({
    this.id,
    required this.name,
    required this.username,
    required this.password,
    required this.createdAt,
  });

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map["id"],
      name: map["name"] ?? "",
      username: map["username"] ?? "",
      password: map["password"] ?? "",
      createdAt: map["created_at"] ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "username": username,
      "password": password,
      "created_at": createdAt,
    };
  }
}

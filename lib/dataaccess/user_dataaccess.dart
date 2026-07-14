import 'package:sqflite/sqflite.dart';

import 'package:catpedia_app/model/user.dart';
import 'package:catpedia_app/provider/database_provider.dart';

class UserDataAccess {
  Future<int> insertUser(User user) async {
    Database database = await DatabaseProvider.instance.database;
    Map<String, dynamic> data = user.toMap();

    if (data["id"] == null) {
      data.remove("id");
    }

    return database.insert("users", data);
  }

  Future<User?> getUserByUsername(String username) async {
    Database database = await DatabaseProvider.instance.database;
    List<Map<String, dynamic>> result = await database.query(
      "users",
      where: "username = ?",
      whereArgs: [username],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return User.fromMap(result.first);
  }

  Future<User?> loginUser(String username, String password) async {
    Database database = await DatabaseProvider.instance.database;
    List<Map<String, dynamic>> result = await database.query(
      "users",
      where: "username = ? AND password = ?",
      whereArgs: [username, password],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return User.fromMap(result.first);
  }

  Future<bool> isUsernameExists(String username) async {
    User? user = await getUserByUsername(username);
    return user != null;
  }
}

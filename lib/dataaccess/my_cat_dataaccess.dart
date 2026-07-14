import 'package:sqflite/sqflite.dart';

import 'package:catpedia_app/model/my_cat.dart';
import 'package:catpedia_app/provider/database_provider.dart';

class MyCatDataAccess {
  Future<int> insertCat(MyCat cat) async {
    Database database = await DatabaseProvider.instance.database;
    Map<String, dynamic> data = cat.toMap();

    if (data["id"] == null) {
      data.remove("id");
    }

    return database.insert("my_cats", data);
  }

  Future<List<MyCat>> getAllCats() async {
    Database database = await DatabaseProvider.instance.database;
    List<Map<String, dynamic>> result = await database.query(
      "my_cats",
      orderBy: "id DESC",
    );

    return result.map((item) => MyCat.fromMap(item)).toList();
  }

  Future<MyCat?> getCatById(int id) async {
    Database database = await DatabaseProvider.instance.database;
    List<Map<String, dynamic>> result = await database.query(
      "my_cats",
      where: "id = ?",
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return MyCat.fromMap(result.first);
  }

  Future<int> updateCat(MyCat cat) async {
    Database database = await DatabaseProvider.instance.database;

    if (cat.id == null) {
      return 0;
    }

    return database.update(
      "my_cats",
      cat.toMap(),
      where: "id = ?",
      whereArgs: [cat.id],
    );
  }

  Future<int> deleteCat(int id) async {
    Database database = await DatabaseProvider.instance.database;

    return database.delete("my_cats", where: "id = ?", whereArgs: [id]);
  }
}

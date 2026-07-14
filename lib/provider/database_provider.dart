import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseProvider {
  DatabaseProvider._init();

  static final DatabaseProvider instance = DatabaseProvider._init();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final directory = await getApplicationDocumentsDirectory();
    final databasePath = join(directory.path, "catpedia.db");

    return openDatabase(
      databasePath,
      version: 2,
      onCreate: (database, version) async {
        await _createMyCatsTable(database);
        await _createUsersTable(database);
      },
      onUpgrade: (database, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _createUsersTable(database);
        }
      },
      onOpen: (database) async {
        await _createMyCatsTable(database);
        await _createUsersTable(database);
      },
    );
  }

  Future<void> _createMyCatsTable(Database database) async {
    await database.execute(
      "CREATE TABLE IF NOT EXISTS my_cats ("
      "id INTEGER PRIMARY KEY AUTOINCREMENT, "
      "breed_id TEXT, "
      "cat_name TEXT, "
      "breed_name TEXT, "
      "origin TEXT, "
      "temperament TEXT, "
      "image_url TEXT, "
      "local_image_path TEXT, "
      "age TEXT, "
      "gender TEXT, "
      "grooming_note TEXT, "
      "care_note TEXT, "
      "created_at TEXT"
      ")",
    );
  }

  Future<void> _createUsersTable(Database database) async {
    await database.execute(
      "CREATE TABLE IF NOT EXISTS users ("
      "id INTEGER PRIMARY KEY AUTOINCREMENT, "
      "name TEXT, "
      "username TEXT UNIQUE, "
      "password TEXT, "
      "created_at TEXT"
      ")",
    );
  }
}

import 'dart:io';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class DatabaseService {
  static Database? _db;
  static final DatabaseService instance = DatabaseService._constructor();

  DatabaseService._constructor();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await getDatabase();
    return _db!;
  }

  Future<String> checkPath(String dbName) async {
    String directory = "";
    if (Platform.isAndroid) {
      final tmp = await getExternalStorageDirectory();
      directory = tmp!.path;
    } else {
      directory = await getDatabasesPath();
    }

    String path = join(directory, dbName);
    print('Halo tvoj file je: ${await File(path).exists()}');
    return path;
  }

  Future<Database> getDatabase() async {
    final dbPath = await checkPath('cba.db');
    print("Our database is in this folder: $dbPath");
    // join(dbDir, 'cba.db');
    Database database;

    if (await File(dbPath).exists()) {
      database = await openDatabase(
        dbPath,
        version: 1,
      );
    } else {
      database = await openDatabase(
        dbPath,
        version: 1,
        onCreate: (db, version) {
          createMigration(db);
        },
      );
    }
    return database;
  }

  Future<void> createMigration(Database db) async {
    const sql = """
      CREATE TABLE Links (
        id INTEGER PRIMARY KEY,
        name TEXT,
        content TEXT,
        url TEXT,
        CONSTRAINT UNQ_name_content UNIQUE (name, content)
      );""";

    await db.execute(sql);
  }
}

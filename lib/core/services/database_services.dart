import 'package:get_x/get_instance/get_instance.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseServices extends GetxService {
  static Database? _db;

  Future<Database?> get db async {
    if (_db == null) {
      _db = await initalDb();
      return _db;
    } else {
      return _db;
    }
  }

  initalDb() async {
    String dbPath = await getDatabasesPath();
    String path = join(dbPath, "note.db");
    Database db = await openDatabase(path, version: 1, onCreate: _onCreate, onUpgrade: _onUpgrade);
    return db;
  }

  _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE "note"(
      "id" INTEGER AUTOINCREMENT NOT NULL PRIMARY KEY,
      "title" TEXT,
      "body" TEXT
      "folder_id" INTEGER,
      FOREIGN KEY (folder_id) REFERENCES folder(id)
      )
    ''');
    await db.execute('''
      CREATE TABLE "folder"(
      "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
      "name" TEXT NOT NULL,
      "color" TEXT
      )
    ''');
  }

  _onUpgrade(Database db, int oldVersion, int newVersion) async {

  }

  queryData(String sql) async {
    Database? mydb = await db;
    List<Map> response = await mydb!.rawQuery(sql);
    return response;
  }
  insertData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawInsert(sql);
    return response;
  }
  updateData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }
  deleteData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql);
    return response;
  }
}

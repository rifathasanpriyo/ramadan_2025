import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHandler {
  Database? _database;

  Future<Database?> get database async {
    if (_database != null) {
      return _database;
    }
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, 'myLocalDataBase');

    // Initialize the database
    _database = await openDatabase(path, version: 1, onCreate: (db, version) {
      db.execute('''
          CREATE TABLE Databasetable(
            id INTEGER PRIMARY KEY,
            location TEXT
          )
        '''); // Corrected SQL statement
    });

    return _database;
  }

  Future<void> insertData(int id, String location) async {
    Database? db = await database;
    await db!.insert('Databasetable', {'id': id, 'location': location});
  }

  Future<List<Map<String, dynamic>>> readData() async {
    Database? db = await database;
    final list = await db!.query('Databasetable');
    return list;
  }
   Future<bool> hasData() async {
    Database? db = await database;
    final result = await db!.query('Databasetable', limit: 1);
    return result.isNotEmpty; // Returns true if data exists
  }

  // Clear all data (for testing purposes)
  Future<void> clearData() async {
    Database? db = await database;
    await db!.delete('Databasetable');
  }

}

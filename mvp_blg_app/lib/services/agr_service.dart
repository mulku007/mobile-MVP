import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/agr.dart';

class AgrService {
  Database? _db;

  Future<Database> _initDb() async {
    if (_db != null) return _db!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'promoteur.db');

    // Supprimer la base pour forcer sa recréation (temporairement !)
    await deleteDatabase(path);

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute('''
          CREATE TABLE IF NOT EXISTS agrs (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT,
            description TEXT,
            promoteurId INTEGER
          )
        ''');
      },
    );
    return _db!;
  }

  Future<List<Agr>> getAgrsByPromoteur(int promoteurId) async {
    final db = await _initDb();
    final result = await db.query(
      'agrs',
      where: 'promoteurId = ?',
      whereArgs: [promoteurId],
    );
    return result.map((map) => Agr.fromMap(map)).toList();
  }

  Future<void> insertAgr(Agr agr) async {
    final db = await _initDb();
    await db.insert('agrs', agr.toMap());
  }

  Future<void> updateAgr(Agr agr) async {
    final db = await _initDb();
    await db.update('agrs', agr.toMap(), where: 'id = ?', whereArgs: [agr.id]);
  }

  Future<void> deleteAgr(int id) async {
    final db = await _initDb();
    await db.delete('agrs', where: 'id = ?', whereArgs: [id]);
  }
}

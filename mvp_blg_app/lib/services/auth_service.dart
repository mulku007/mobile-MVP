import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/promoteur.dart';

class AuthService {
  Database? _db;

  Future<Database> _initDb() async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'promoteur.db');

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute('''
          CREATE TABLE promoteurs (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT,
            email TEXT UNIQUE,
            motDePasse TEXT
          )
        ''');
      },
    );
    return _db!;
  }

  Future<void> register(Promoteur promoteur) async {
    final db = await _initDb();
    await db.insert('promoteurs', promoteur.toMap());
  }

  Future<Promoteur?> login(String email, String motDePasse) async {
    final db = await _initDb();
    final maps = await db.query(
      'promoteurs',
      where: 'email = ? AND motDePasse = ?',
      whereArgs: [email, motDePasse],
    );

    if (maps.isNotEmpty) {
      return Promoteur.fromMap(maps.first);
    }
    return null;
  }
}

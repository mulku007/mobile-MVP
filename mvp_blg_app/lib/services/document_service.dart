import 'package:mvp_blg_app/models/DocumentAgr.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DocumentService {
  Future<Database> _getDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'promoteur.db');
    return openDatabase(path);
  }

  Future<void> insertDocument(Document doc) async {
    final db = await _getDb();
    await db.insert('documents', doc.toMap());
  }

  Future<List<Document>> getDocumentsByAgr(int agrId) async {
    final db = await _getDb();
    final result = await db.query(
      'documents',
      where: 'agrId = ?',
      whereArgs: [agrId],
    );
    return result.map((e) => Document.fromMap(e)).toList();
  }
}

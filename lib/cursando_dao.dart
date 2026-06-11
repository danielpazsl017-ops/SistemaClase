import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';
import 'cursando.dart';

class CursandoDao {
  final DatabaseHelper _dbHelper =
      DatabaseHelper.instance;
  Future<void> inserirCursando(
      Cursando c) async {
    final db = await _dbHelper.database;
    await db.insert(
      "cursando",
      c.toMap(),
      conflictAlgorithm:
          ConflictAlgorithm.replace,
    );
  }
  Future<List<Map<String, dynamic>>>
      listarCursandoJoin() async {
    final db = await _dbHelper.database;
    return await db.rawQuery('''
      SELECT
        c.id,
        e.nome AS estudante,
        d.nome AS disciplina

      FROM cursando c

      INNER JOIN estudante e
      ON c.estudante_id = e.id

      INNER JOIN disciplina d
      ON c.disciplina_id = d.id
    ''');
  }
  Future<void> deleteCursando(
      int id) async {
    final db = await _dbHelper.database;
    await db.delete(
      "cursando",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}
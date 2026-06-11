import 'database_helper.dart';
import 'package:trabajo1/estudante.dart';
import 'package:sqflite/sqflite.dart';
import 'package:trabajo1/estudante.dart';

class EstudanteDao {
 final DatabaseHelper _dbHelper =
    DatabaseHelper.instance;

  
  Future<void> inserirEstudante(Estudante e) async {
    final db = await _dbHelper.database;
    await db.insert(
      "estudante",
      e.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

 
  Future<void> editarEstudante(Estudante e) async {
    final db = await _dbHelper.database;
    await db.update(
      "estudante",
      e.toMap(),
      where: "id = ?",
      whereArgs: [e.id],
    );
  }

  //excluir
  Future<void> deleteEstudante(int index) async {
    final db = await _dbHelper.database;
    await db.delete(
      "estudante",
      where: "id = ?",
      whereArgs: [index],
    );
  }

  Future<List<Estudante>> listarEstudantes() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query("estudante");
    return List.generate(maps.length, (index) {
      return Estudante.fromMap(maps[index]);
    });
  }
}
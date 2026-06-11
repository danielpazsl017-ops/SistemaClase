import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {

  static final DatabaseHelper instance =
      DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB('escola.db');
    return _database!;
  }

  
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }
  Future _createDB(Database db, int version) async {

    // tabla estudiante
    await db.execute('''

      CREATE TABLE estudante (

        id INTEGER PRIMARY KEY AUTOINCREMENT,

        nome TEXT NOT NULL,

        idade INTEGER NOT NULL

      )

    ''');
    // tabla disciplina
  
    await db.execute('''

      CREATE TABLE disciplina (

        id INTEGER PRIMARY KEY AUTOINCREMENT,

        nome TEXT NOT NULL,

        professor TEXT NOT NULL

      )

    ''');

 
    // tabla cursando
 

    await db.execute('''

      CREATE TABLE cursando (

        id INTEGER PRIMARY KEY AUTOINCREMENT,

        estudante_id INTEGER NOT NULL,

        disciplina_id INTEGER NOT NULL

      )

    ''');
  }
}
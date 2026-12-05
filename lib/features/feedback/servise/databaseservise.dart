
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();

    return await openDatabase(
      '$dbPath/userfeedback.db',
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE user_details (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            contact TEXT,
            issue_title TEXT,
            category TEXT,
            description TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            'ALTER TABLE user_details ADD COLUMN issue_title TEXT',
          );
          await db.execute(
            'ALTER TABLE user_details ADD COLUMN category TEXT',
          );
          await db.execute(
            'ALTER TABLE user_details ADD COLUMN description TEXT',
          );
        }
      },
    );
  }

  // Save User Details
  Future<int> insertUserDetails({
    required String name,
    required String email,
    required String contact,
  }) async {
    final db = await database;

    return await db.insert(
      'user_details',
      {
        'name': name,
        'email': email,
        'contact': contact,
      },
    );
  }

  // Save Bug Details
  Future<int> updateBugDetails({
    required int userId,
    required String title,
    required String category,
    required String description,
  }) async {
    final db = await database;

    return await db.update(
      'user_details',
      {
        'issue_title': title,
        'category': category,
        'description': description,
      },
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  Future<void> getAllUsers() async {
    final db = await database;

    final result = await db.query('user_details');

    print(result);
  }
}

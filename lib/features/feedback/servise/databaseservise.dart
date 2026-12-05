
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _database;

  // Get Database
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  // Initialize Database
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();

    return await openDatabase(
      '$dbPath/userfeedback.db',
      version: 3,

      // Create Tables
      onCreate: (db, version) async {
        // User Details and Bug Details Table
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

        // Media Files Table
        await db.execute('''
          CREATE TABLE media_files (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id INTEGER,
            file_uri TEXT,
            file_name TEXT,
            media_type TEXT,
            created_at TEXT
          )
        ''');
      },

      // Upgrade Database
      onUpgrade: (db, oldVersion, newVersion) async {

        // Version 1 to Version 2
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

        // Version 2 to Version 3
        if (oldVersion < 3) {
          await db.execute('''
            CREATE TABLE media_files (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              user_id INTEGER,
              file_uri TEXT,
              file_name TEXT,
              media_type TEXT,
              created_at TEXT
            )
          ''');
        }
      },
    );
  }

  // Insert User Details
  Future<int> insertUserDetails({
    required String name,
    required String email,
    required String contact,
  }) async {
    final db = await database;

    return await db.insert('user_details', {
      'name': name,
      'email': email,
      'contact': contact,
    });
  }

  // Update Bug Details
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

  Future<int> insertMedia({
    required int userId,
    required String fileUri,
    required String fileName,
    required String mediaType,
  }) async {
    final db = await database;

    return await db.insert('media_files', {
      'user_id': userId,
      'file_uri': fileUri,
      'file_name': fileName,
      'media_type': mediaType,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  // Get All Users
  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await database;

    return await db.query('user_details');
  }

  Future<List<Map<String, dynamic>>> getAllMedia() async {
    final db = await database;

    return await db.query('media_files');
  }

  Future<void> printAllMedia() async {
    final db = await database;

    final result = await db.query('media_files');

    for (var media in result) {
      print('MEDIA DATA: $media');
    }
  }
}

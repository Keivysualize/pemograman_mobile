import 'package:movieku_app/src/data/models/movie_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// (Tugas 5) Penyimpanan Permanen dengan SQLite
class MovieLocalDataSource {
  static final MovieLocalDataSource instance = MovieLocalDataSource._init();
  static Database? _database;

  MovieLocalDataSource._init();

  // Mengganti nama tabel untuk "booking"
  final String _tableName = 'booked_movies';

  Future<Database> get database async {
    if (_database != null) return _database!;
    // Mengganti nama file database (menjadi v2) untuk memaksa pembuatan database baru
    _database = await _initDB('movies_v2.db');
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
    // Membuat tabel untuk menyimpan film yang di-booking
    await db.execute('''
      CREATE TABLE $_tableName (
        id INTEGER PRIMARY KEY,
        title TEXT NOT NULL,
        overview TEXT NOT NULL,
        posterPath TEXT NOT NULL
      )
    ''');
  }

  // Create (Menambah tiket booking)
  Future<void> insertBooking(Movie movie) async {
    final db = await instance.database;
    await db.insert(
      _tableName,
      movie.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Read (Mengambil semua tiket booking)
  Future<List<Movie>> getBookedMovies() async {
    final db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(_tableName);

    if (maps.isEmpty) {
      return [];
    }
    
    // Mengubah List<Map> menjadi List<Movie>
    return maps.map((json) => Movie.fromJson(json)).toList();
  }

  // Helper untuk mengecek apakah film sudah di-booking
  Future<bool> isBooked(int id) async {
    final db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
    return maps.isNotEmpty;
  }

  // Delete (Membatalkan booking)
  Future<void> deleteBooking(int id) async {
    final db = await instance.database;
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}


import 'package:flutter_test/flutter_test.dart';
// Sesuaikan path import ini dengan struktur folder Anda
import 'package:movieku_app/src/data/models/movie_model.dart'; 

// (Tugas 6) Unit Test
void main() {
  // Grup tes untuk Movie Model
  group('Movie Model Test', () {
    
    // Kasus uji pertama: parsing dari JSON
    test('Should correctly parse from JSON', () {
      // 1. Arrange - Siapkan data dummy JSON
      final Map<String, dynamic> jsonMap = {
        'id': 123,
        'title': 'Test Movie',
        'overview': 'This is an overview.',
        'poster_path': '/test.jpg',
      };

      // 2. Act - Panggil method yang ingin diuji
      final movie = Movie.fromJson(jsonMap);

      // 3. Assert - Pastikan hasilnya sesuai harapan
      expect(movie.id, 123);
      expect(movie.title, 'Test Movie');
      expect(movie.posterPath, '/test.jpg');
    });

    test('Should handle null poster_path gracefully', () {
      // 1. Arrange
      final Map<String, dynamic> jsonMap = {
        'id': 456,
        'title': 'Another Movie',
        'overview': 'Another overview.',
        'poster_path': null, // Kasus null
      };

      // 2. Act
      final movie = Movie.fromJson(jsonMap);

      // 3. Assert
      // Pastikan posterPath menjadi string kosong (Null Safety)
      expect(movie.posterPath, '');
    });

     test('Should handle null title and overview', () {
      // 1. Arrange
      final Map<String, dynamic> jsonMap = {
        'id': 789,
        'title': null,
        'overview': null,
        'poster_path': '/image.jpg',
      };

      // 2. Act
      final movie = Movie.fromJson(jsonMap);

      // 3. Assert
      expect(movie.title, 'No Title');
      expect(movie.overview, 'No Overview');
    });

    // Tes untuk toJson (untuk SQLite)
    test('Should correctly convert to JSON map', () {
      // 1. Arrange
      final movie = Movie(
        id: 1,
        title: 'Test',
        overview: 'Desc',
        posterPath: '/img.jpg',
      );

      // 2. Act
      final jsonMap = movie.toJson();

      // 3. Assert
      final expectedMap = {
        'id': 1,
        'title': 'Test',
        'overview': 'Desc',
        'posterPath': '/img.jpg',
      };
      expect(jsonMap, expectedMap);
    });

  });
}


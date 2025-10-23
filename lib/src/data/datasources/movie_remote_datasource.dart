import 'dart:convert'; // <-- INI DIA PERBAIKANNYA
import 'package:http/http.dart' as http;
import 'package:movieku_app/src/data/models/movie_model.dart';

// (Tugas 4) Mengambil data dari REST API
class MovieRemoteDataSource {
  // API Key Anda sudah dimasukkan
  static const String _apiKey = '0f03bba5e1dd6054cd6c2875f91ff6f6';
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  // Function untuk mengambil film populer
  Future<List<Movie>> getPopularMovies() async {
    final response = await http
        .get(Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey'));

    if (response.statusCode == 200) {
      // (Tugas 4) Parsing JSON
      // Error kedua ('json' isn't defined) akan hilang setelah 'dart:convert' di-import
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      
      // (Tugas 4) Control Flow: loop 'map'
      return results.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat daftar film');
    }
  }
}


// (Tugas 4) OOP Singkat, Class, Variabel, Tipe Data, Null Safety
class Movie {
  final int id;
  final String title;
  final String overview;
  final String posterPath;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
  });

  // Factory constructor untuk membuat instance Movie dari JSON (Tugas 4)
  // Ini digunakan saat mengambil data dari API
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'] ?? 'No Title',
      overview: json['overview'] ?? 'No Overview',
      // Memberikan nilai default jika poster_path null
      posterPath: json['poster_path'] ?? '',
    );
  }

  // Method untuk mengubah Movie object menjadi Map (untuk SQLite)
  // Ini digunakan saat menyimpan data ke database lokal
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'posterPath': posterPath,
    };
  }
}


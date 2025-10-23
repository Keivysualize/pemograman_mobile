import 'package:flutter/material.dart';
import 'package:movieku_app/src/data/models/movie_model.dart';
// Menggunakan import relatif untuk 'movie_detail_screen.dart'
import '../screens/movie_detail_screen.dart';

// (Tugas 1) UI Bagus - Widget custom untuk list item
class MovieCard extends StatelessWidget {
  final Movie movie;
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    // (Tugas 4) GestureDetector untuk deteksi tap/klik
    return GestureDetector(
      onTap: () {
        // (Tugas 4) Navigasi ke halaman detail
        Navigator.push(
          context,
          MaterialPageRoute(
            // Passing data movie ke halaman detail
            builder: (context) {
              return MovieDetailScreen(movie: movie);
            },
          ),
        );
      },
      // Menggunakan Card agar styling konsisten dengan tema
      child: Card(
        // (Tugas 4) Row untuk layout horizontal
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // (Tugas 3 & 4) Menampilkan Image dari network
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
              child: Image.network(
                // Cek jika posterPath kosong
                movie.posterPath.isEmpty
                    ? 'https://placehold.co/100x150/303030/FFFFFF?text=MovieKu'
                    : 'https://image.tmdb.org/t/p/w200${movie.posterPath}',
                width: 100,
                height: 150,
                fit: BoxFit.cover,
                // (Tugas 3) Menampilkan loading progress saat gambar dimuat
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 100,
                    height: 150,
                    color: Colors.grey[800],
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
                // Menampilkan placeholder jika gambar error
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 150,
                    color: Colors.grey[800],
                    child: const Icon(Icons.movie, color: Colors.white54),
                  );
                },
              ),
            ),
            // (Tugas 4) Expanded agar teks mengisi sisa ruang
            Expanded(
              // (Tugas 4) Padding
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                // (Tugas 4) Column untuk layout vertikal
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      movie.overview,
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


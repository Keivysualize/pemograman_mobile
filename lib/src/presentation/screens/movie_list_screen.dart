import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movieku_app/src/presentation/providers/movie_providers.dart';
import 'package:movieku_app/src/presentation/widgets/movie_card.dart';

// (Tugas 2) Ubah menjadi ConsumerWidget agar bisa "mendengarkan" provider
class MovieListScreen extends ConsumerWidget {
  const MovieListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // "watch" provider. UI akan rebuild saat state provider berubah.
    final asyncMovies = ref.watch(popularMoviesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MovieKu - Populer'),
      ),
      // (Tugas 3) "when" adalah cara elegan dari Riverpod untuk menangani
      // state loading, error, dan data
      body: asyncMovies.when(
        // Menampilkan loading spinner
        loading: () => const Center(child: CircularProgressIndicator()),
        
        // Menampilkan pesan error (bisa dibuat lebih baik dari Teks)
        error: (err, stack) => Center(
          child: Text('Gagal memuat data: $err'),
        ),
        
        // Menampilkan data jika berhasil
        data: (movies) {
          if (movies.isEmpty) {
            return const Center(child: Text('Tidak ada film populer saat ini.'));
          }
          // (Tugas 4) ListView untuk menampilkan daftar
          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              // Menggunakan widget custom (Tugas 1)
              return MovieCard(movie: movie);
            },
          );
        },
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movieku_app/src/data/models/movie_model.dart';
import 'package:movieku_app/src/presentation/providers/movie_providers.dart';

// (Tugas 4) Halaman Detail, diubah jadi ConsumerWidget (Tugas 2)
class MovieDetailScreen extends ConsumerWidget {
  final Movie movie; // Menerima data film (Passing data)

  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // (Tugas 5) Pantau status booking film ini
    final isBookedAsync = ref.watch(isBookedProvider(movie.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        // Kita tidak lagi menggunakan 'actions' untuk ikon hati
      ),
      body: SingleChildScrollView(
        // Agar bisa di-scroll jika konten panjang
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // (Tugas 3 & 4) Gambar Poster
            Image.network(
              movie.posterPath.isEmpty
                  ? 'https://placehold.co/400x600/303030/FFFFFF?text=MovieKu'
                  : 'https://image.tmdb.org/t/p/w500${movie.posterPath}',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 400,
                  color: Colors.grey[800],
                  child: const Center(
                      child: Icon(Icons.movie, size: 50, color: Colors.white54)),
                );
              },
            ),
            const SizedBox(height: 16),
            Text(
              movie.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'Overview',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              movie.overview,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
            const SizedBox(height: 24), // Spasi sebelum tombol

            // (Tugas 5 & 3) Tombol Booking Tiket
            isBookedAsync.when(
              data: (isBooked) {
                return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: Icon(
                      isBooked ? Icons.check_circle : Icons.confirmation_num,
                    ),
                    label: Text(
                      isBooked ? 'Sudah Dipesan' : 'Pesan Tiket Sekarang',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isBooked ? Colors.grey[600] : Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onPressed: () async {
                      // Panggil notifier untuk menambah/menghapus booking
                      await ref
                          .read(bookingProvider.notifier)
                          .toggleBooking(movie);

                      // (Tugas 3) Tampilkan notifikasi (Alert)
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isBooked
                                  ? 'Pesanan dibatalkan'
                                  : 'Tiket berhasil dipesan!',
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      }
                      // Refresh provider
                      ref.invalidate(isBookedProvider(movie.id));
                    },
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, s) => Center(
                child: Text('Error: $e'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


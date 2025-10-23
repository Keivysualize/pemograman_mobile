import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movieku_app/src/data/datasources/movie_local_datasource.dart';
import 'package:movieku_app/src/data/datasources/movie_remote_datasource.dart';
import 'package:movieku_app/src/data/models/movie_model.dart';

// --- Provider untuk Data API (Tugas 2 & 3) ---

// 1. Provider untuk data source remote (agar bisa di-mock)
final movieRemoteDataSourceProvider = Provider(
  (ref) => MovieRemoteDataSource(),
);

// 2. Provider untuk data source lokal
final movieLocalDataSourceProvider = Provider(
  (ref) => MovieLocalDataSource.instance,
);

// 3. FutureProvider untuk mengambil list film populer
// Ini otomatis menangani state loading, data, dan error
final popularMoviesProvider = FutureProvider<List<Movie>>((ref) async {
  final movieRepository = ref.read(movieRemoteDataSourceProvider);
  return movieRepository.getPopularMovies();
});

// --- Provider untuk Booking (Tugas 5 & 2) ---

// StateNotifier untuk mengelola state daftar film yang di-booking
class BookingNotifier extends StateNotifier<AsyncValue<List<Movie>>> {
  final MovieLocalDataSource _localDataSource;

  BookingNotifier(this._localDataSource) : super(const AsyncLoading()) {
    loadBookedMovies(); // Langsung muat data saat diinisialisasi
  }

  // Memuat data dari DB
  Future<void> loadBookedMovies() async {
    try {
      state = const AsyncLoading();
      final movies = await _localDataSource.getBookedMovies();
      state = AsyncData(movies);
    } catch (e, s) {
      state = AsyncError(e, s);
    }
  }

  // Menambah atau menghapus booking
  Future<void> toggleBooking(Movie movie) async {
    try {
      final isCurrentlyBooked = await _localDataSource.isBooked(movie.id);
      if (isCurrentlyBooked) {
        // Jika sudah di-booking, kita hapus (batalkan)
        await _localDataSource.deleteBooking(movie.id);
      } else {
        // Jika belum, kita masukan (booking)
        await _localDataSource.insertBooking(movie);
      }
      // Muat ulang data dari DB untuk update state
      await loadBookedMovies();
    } catch (e) {
      // Jika terjadi error, state sebelumnya tetap dipertahankan
      print('Error toggling booking: $e');
    }
  }
}

// StateNotifierProvider untuk BookingNotifier
final bookingProvider =
    StateNotifierProvider<BookingNotifier, AsyncValue<List<Movie>>>((ref) {
  final localDataSource = ref.read(movieLocalDataSourceProvider);
  return BookingNotifier(localDataSource);
});

// Provider untuk mengecek status booking satu film
final isBookedProvider = FutureProvider.family<bool, int>((ref, movieId) async {
  final localDataSource = ref.read(movieLocalDataSourceProvider);
  return localDataSource.isBooked(movieId);
});


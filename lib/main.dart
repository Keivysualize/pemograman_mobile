import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movieku_app/src/core/theme.dart';
import 'package:movieku_app/src/presentation/screens/movie_list_screen.dart';

// 1. Ubah main menjadi async
void main() async { 
  // 2. Tambahkan baris ini. Ini adalah SOLUSINYA.
  // Baris ini memastikan semua plugin (termasuk sqflite) sudah siap
  // sebelum runApp() dipanggil.
  WidgetsFlutterBinding.ensureInitialized(); 
  
  // 3. Kode Anda yang sebelumnya
  // ProviderScope adalah widget dari Riverpod yang menyimpan state aplikasi
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MovieKu',
      // Menggunakan tema kustom (Tugas 1 & 4)
      theme: AppTheme.darkTheme, 
      debugShowCheckedModeBanner: false,
      // Halaman utama kita
      home: const MovieListScreen(), 
    );
  }
}


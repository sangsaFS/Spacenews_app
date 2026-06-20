import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:spacenews_app/screens/splash_screen.dart';

void main() async {
  // Wajib dipanggil sebelum menginisialisasi Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Mengaktifkan layanan Firebase di aplikasi Flutter
  try {
    // Memasukkan konfigurasi Firebase secara manual untuk Web/Chrome
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyCr_J3OAsJ4vMD6zrjEWtekP-qYS8GoM8s",
        authDomain: "spacenews-core-d4f58.firebaseapp.com",
        projectId: "spacenews-core-d4f58",
        storageBucket: "spacenews-core-d4f58.firebasestorage.app",
        messagingSenderId: "922236685294",
        appId: "1:922236685294:web:ce01c65806fcfd3261dcff",
      ),
    );
    print("Firebase Berhasil Terhubung di Chrome!");
  } catch (e) {
    print("Firebase initialization error: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpaceNews Core',
      debugShowCheckedModeBanner:
          false, // Menghilangkan tulisan "DEBUG" di pojok kanan atas
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(),
    );
  }
}

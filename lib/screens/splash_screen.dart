import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart'; // Import SharedPreferences
import 'registration_screen.dart';
import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkSessionAndNavigate();
  }

  // Fungsi untuk mengecek status login user di Local Storage (SharedPreferences)
  Future<void> _checkSessionAndNavigate() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // Mengambil status 'isLoggedIn'. Jika tidak ada, otomatis bernilai false
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    // Timer delay tepat 3 detik sesuai ketentuan soal
    Timer(const Duration(seconds: 3), () {
      if (isLoggedIn) {
        // Jika sudah login, langsung ke Dashboard Utama tanpa lewat Login/Daftar
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainScreen()),
        );
      } else {
        // Jika belum login, arahkan ke Halaman Daftar
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const RegistrationScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 150,
              height: 150,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.newspaper, size: 100, color: Colors.blue),
            ),
            const SizedBox(height: 30),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

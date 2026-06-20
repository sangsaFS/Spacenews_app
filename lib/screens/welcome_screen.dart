import 'package:flutter/material.dart';
import 'main_screen.dart'; // Kita akan buat file ini setelah ini

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Gambar ilustrasi jurnalisme dari internet
              Image.network(
                'https://img.freepik.com/free-vector/news-concept-illustration_114360-5110.jpg',
                height: 250,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.article, size: 100, color: Colors.blue),
              ),
              const SizedBox(height: 40),

              // Teks Sambutan
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Welcome to Space News Core Application",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Tombol untuk lanjut ke Dashboard
              ElevatedButton(
                onPressed: () {
                  // Pindah ke Main Screen (Dashboard) dan tidak bisa di-back ke Welcome
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MainScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
                child: const Text(
                  'Mulai Membaca',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

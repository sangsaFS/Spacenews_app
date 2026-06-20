import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firestore
import 'package:firebase_auth/firebase_auth.dart'; // Import Auth untuk cek ID User

class DetailScreen extends StatefulWidget {
  final Map<String, dynamic> article; // Menerima data objek artikel dari Home

  const DetailScreen({super.key, required this.article});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFavorite = false;
  String?
  _favDocId; // Menyimpan ID dokumen Firestore untuk memudahkan penghapusan
  final String? _userId = FirebaseAuth.instance.currentUser?.uid;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  // Fungsi untuk mengecek apakah artikel ini sudah pernah difavoritkan oleh user ini
  Future<void> _checkFavoriteStatus() async {
    if (_userId == null) return;

    final int articleId = widget.article['id'] ?? 0;

    final query = await FirebaseFirestore.instance
        .collection('favorites')
        .where('userId', isEqualTo: _userId)
        .where('articleId', isEqualTo: articleId)
        .get();

    if (query.docs.isNotEmpty) {
      setState(() {
        _isFavorite = true;
        _favDocId = query.docs.first.id; // Ambil ID dokumennya
      });
    }
  }

  // Fungsi tambah/hapus favorit di Firestore
  Future<void> _toggleFavorite() async {
    if (_userId == null) return;

    final int articleId = widget.article['id'] ?? 0;
    final String title = widget.article['title'] ?? 'No Title';

    if (_isFavorite) {
      // Jika sudah favorit, maka hapus dari Firestore
      if (_favDocId != null) {
        await FirebaseFirestore.instance
            .collection('favorites')
            .doc(_favDocId)
            .delete();
        setState(() {
          _isFavorite = false;
          _favDocId = null;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Dihapus dari Favorit")));
      }
    } else {
      // Jika belum favorit, tambah ke koleksi "favorites" di Firestore
      final docRef = await FirebaseFirestore.instance
          .collection('favorites')
          .add({
            'userId': _userId,
            'articleId': articleId,
            'title': title,
            'timestamp': FieldValue.serverTimestamp(),
          });

      setState(() {
        _isFavorite = true;
        _favDocId = docRef.id;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Berhasil ditambahkan ke Favorit!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Membaca data dari parameter REST API SpaceFlight
    final String title = widget.article['title'] ?? 'No Title';
    final String imageUrl = widget.article['image_url'] ?? '';
    final String summary = widget.article['summary'] ?? 'No Summary Available';
    final String newsSite = widget.article['news_site'] ?? 'Unknown Source';

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Artikel"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          // Icon Berbentuk Hati di AppBar sesuai spesifikasi nomor 7
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : Colors.white,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Foto berita berukuran besar
            if (imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  height: 230,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 100),
                ),
              ),
            const SizedBox(height: 16),

            // Judul Lengkap
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Media Penerbit
            Text(
              "Penerbit: $newsSite",
              style: const TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.blueGrey,
              ),
            ),
            const Divider(height: 32),

            // Teks Ringkasan (Summary)
            Text(
              summary,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

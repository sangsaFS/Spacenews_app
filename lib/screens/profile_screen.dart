import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import untuk Deteksi User & Sign Out
import 'package:cloud_firestore/cloud_firestore.dart'; // Import untuk Ambil Data Firestore
import 'package:shared_preferences/shared_preferences.dart';
import 'registration_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _namaLengkap = "Memuat...";
  String _emailUser = "Memuat...";
  String _akunInstagram = "Memuat...";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getUserData();
  }

  // Fungsi mengambil data user yang sedang aktif dari Firestore
  Future<void> _getUserData() async {
    try {
      // 1. Ambil UID dari user yang sedang login saat ini
      User? currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser != null) {
        String uid = currentUser.uid;

        // 2. Ambil dokumen user dari Firestore berdasarkan UID tersebut
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .get();

        if (userDoc.exists) {
          setState(() {
            _namaLengkap = userDoc['name'] ?? 'No Name';
            _emailUser = userDoc['email'] ?? 'No Email';
            _akunInstagram = userDoc['instagram'] ?? '@username';
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      print("Error mengambil data profile: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Fungsi Log Out Akun
  Future<void> _handleLogOut() async {
    // 1. Hapus status session login di SharedPreferences Local Storage
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);

    // 2. Lakukan Sign Out dari Firebase server
    await FirebaseAuth.instance.signOut();

    // 3. Bersihkan tumpukan halaman dan kembali ke halaman pendaftaran
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const RegistrationScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            ) // Tampilkan loading saat ambil data
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Center(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    // Foto Profil lingkaran
                    const CircleAvatar(
                      radius: 60,
                      backgroundImage: NetworkImage(
                        'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png',
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Kartu Informasi Pengguna Dinamis
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(
                                Icons.person,
                                color: Colors.blue,
                              ),
                              title: const Text("Nama Lengkap"),
                              subtitle: Text(
                                _namaLengkap,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            const Divider(),
                            ListTile(
                              leading: const Icon(
                                Icons.email,
                                color: Colors.blue,
                              ),
                              title: const Text("Email"),
                              subtitle: Text(
                                _emailUser,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            const Divider(),
                            ListTile(
                              leading: const Icon(
                                Icons.camera_alt,
                                color: Colors.blue,
                              ),
                              title: const Text("Instagram"),
                              subtitle: Text(
                                _akunInstagram,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Tombol Log Out Asli
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _handleLogOut,
                        icon: const Icon(Icons.logout, color: Colors.white),
                        label: const Text(
                          "Log Out",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

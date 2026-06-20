import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> notifications = [
      {
        'title': 'Berita Populer Hari Ini!',
        'body': 'Peluncuran roket terbaru memecahkan rekor dunia baru.',
        'time': '10 Menit yang lalu',
      },
      {
        'title': 'Sistem Diperbarui',
        'body': 'SpaceNews Core kini mendukung mode baca yang lebih cepat.',
        'time': '2 Jam yang lalu',
      },
      {
        'title': 'Selamat Datang!',
        'body':
            'Terima kasih telah bergabung di SpaceNews Core Advanced International News Portal.',
        'time': '1 Hari yang lalu',
      },
    ];

    return Scaffold(
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
            ),
            child: ListTile(
              // UBAH BAGIAN INI: dari 'padding' menjadi 'contentPadding'
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              leading: const CircleAvatar(
                backgroundColor: Colors.blue,
                child: Icon(Icons.notifications_active, color: Colors.white),
              ),
              title: Text(
                notif['title'] ?? '',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(notif['body'] ?? ''),
              ),
              trailing: Text(
                notif['time'] ?? '',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // 🔳 background putih
      appBar: AppBar(
        backgroundColor: const Color(0xFF001E6C),
         iconTheme: const IconThemeData(color: Colors.white,
        ),
        title: const Align(
          alignment: Alignment.centerLeft, // 🔹 judul di sisi kiri
          child: Text(
            'Profil Klub',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🔵 Logo klub
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/logo.jpg'),
              backgroundColor: Colors.white,
            ),
            const SizedBox(height: 20),

            const Text(
              'PS GALAXY',
              style: TextStyle(
                fontSize: 26,
                color: Color(0xFF001E6C),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 6),

            const Text(
              'Didirikan Tahun 1983 • Klub Sepak Bola Amatir',
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),
            const SizedBox(height: 20),

            // 🏟️ Deskripsi klub
            Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade100),
              ),
              padding: const EdgeInsets.all(16),
              child: const Text(
                'PS Galaxy adalah klub sepak bola amatir yang berbasis di Desa Gedangan, Kecamatan Rembang, Kabupaten Rembang, Jawa Tengah. '
                'Lahir dari semangat anak muda dengan visi mengembangkan bakat sepak bola lokal, PS Galaxy menjadi wadah bagi generasi muda '
                'untuk mengasah kemampuan, memperkuat mental juang, serta menanamkan nilai disiplin dan sportivitas dalam setiap pertandingan.',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  height: 1.6,
                ),
                textAlign: TextAlign.justify,
              ),
            ),

            const SizedBox(height: 20),

            // ⚽ Info tambahan
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                InfoCard(
                  icon: Icons.location_on,
                  title: 'Home Base',
                  value: 'Galaxy Traditional Stadium, Rembang',
                ),
                InfoCard(
                  icon: Icons.sports_soccer,
                  title: 'Warna Jersey',
                  value: 'Biru & Emas',
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                InfoCard(
                  icon: Icons.person,
                  title: 'Pelatih',
                  value: 'Agus Prasetyo',
                ),
                InfoCard(
                  icon: Icons.calendar_today,
                  title: 'Tahun Berdiri',
                  value: '1983',
                ),
              ],
            ),
            const SizedBox(height: 30),

            // 🔙 Tombol kembali ke beranda
            SizedBox(
              width: 200,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF001E6C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Kembali ke Beranda',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 Widget Info Card kecil (untuk Markas, Pelatih, dll)
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.blue.shade100),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF001E6C), size: 26),
            const SizedBox(height: 6),
            Text(
              title,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

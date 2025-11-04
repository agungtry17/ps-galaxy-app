import 'package:flutter/material.dart';

class PengaturanPage extends StatelessWidget {
  const PengaturanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF001E6C),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        title: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Pengaturan Aplikasi",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Column(
        children: [
          // 🔹 Daftar pengaturan
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const SizedBox(height: 10),
                _buildSectionTitle("Akun"),
                _buildSettingItem(
                  icon: Icons.person,
                  title: "Edit Profil",
                  subtitle: "Perbarui data diri pemain",
                  onTap: () {},
                ),
                _buildSettingItem(
                  icon: Icons.lock,
                  title: "Ganti Password",
                  subtitle: "Ubah kata sandi akun kamu",
                  onTap: () {},
                ),

                const SizedBox(height: 20),
                _buildSectionTitle("Aplikasi"),
                _buildSettingItem(
                  icon: Icons.notifications,
                  title: "Notifikasi",
                  subtitle: "Atur pemberitahuan aplikasi",
                  onTap: () {},
                ),
                _buildSettingItem(
                  icon: Icons.color_lens,
                  title: "Tema",
                  subtitle: "Ganti warna tampilan (coming soon)",
                  onTap: () {},
                ),

                const SizedBox(height: 20),
                _buildSectionTitle("Lainnya"),
                _buildSettingItem(
                  icon: Icons.info,
                  title: "Tentang Aplikasi",
                  subtitle: "Versi 1.0.0 - PS Galaxy Management App",
                  onTap: () {},
                ),
                _buildSettingItem(
                  icon: Icons.logout,
                  title: "Logout",
                  subtitle: "Kembali ke halaman login",
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                  },
                ),
              ],
            ),
          ),

          // 🔙 Tombol kembali ke beranda
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: SizedBox(
              width: 200,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0066CC),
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
          ),
        ],
      ),
    );
  }

  // 🔹 Widget Judul Bagian
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF1A237E),
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // 🔹 Widget Item Pengaturan
  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFFFC107)),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF1A237E),
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}

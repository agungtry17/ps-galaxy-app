import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // 🔳 Background putih
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🔵 Logo berbentuk lingkaran
              CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/logo.jpg'),
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 24),

              // 🏆 Judul aplikasi
              Text(
                'PS GALAXY',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF001E6C), // biru tua khas klub
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),

              // 💬 Deskripsi singkat
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  'Aplikasi Resmi Klub PS Galaxy\nKelola Data, Jadwal, dan Prestasi Tim Amatir.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 🔹 Kotak login di tengah
              Container(
                width: 300,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue.shade100, width: 1),
                ),
                child: Column(
                  children: [
                    // 🧑 Username
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon:
                            Icon(Icons.person, color: Color(0xFF001E6C)),
                        hintText: 'Username',
                        hintStyle: TextStyle(color: Colors.black45),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: Colors.blue.shade200, width: 1),
                        ),
                      ),
                      style: TextStyle(color: Colors.black87),
                    ),
                    const SizedBox(height: 14),

                    // 🔒 Password
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        prefixIcon:
                            Icon(Icons.lock, color: Color(0xFF001E6C)),
                        hintText: 'Password',
                        hintStyle: TextStyle(color: Colors.black45),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: Colors.blue.shade200, width: 1),
                        ),
                      ),
                      style: TextStyle(color: Colors.black87),
                    ),
                    const SizedBox(height: 20),

                    // 🚀 Tombol masuk
                    SizedBox(
                      width: 180,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/beranda');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF001E6C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'MASUK',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

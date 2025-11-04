import 'package:flutter/material.dart';

class DataPage extends StatelessWidget {
  final List<Map<String, String>> pemain = [
    {
      'nama': 'Bayu Pratama',
      'posisi': 'Kiper',
      'nomor': '1',
      'foto': 'assets/images/bayu.jpg',
    },
    {
      'nama': 'Agung Try',
      'posisi': 'Gelandang',
      'nomor': '18',
      'foto': 'assets/images/agung.jpg',
    },
    {
      'nama': 'Ahamd Zarir',
      'posisi': 'Bek Tengah',
      'nomor': '21',
      'foto': 'assets/images/zarir.jpg',
    },
    {
      'nama': 'Bagas Adi Luhung',
      'posisi': 'Striker',
      'nomor': '10',
      'foto': 'assets/images/bagas.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF001E6C),
         iconTheme: const IconThemeData(color: Colors.white,
        ),
        title: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Data Pemain PS Galaxy',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Column(
        children: [
          // 🔹 Grid pemain
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: pemain.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // dua kartu per baris
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8, // tinggi kartu lebih besar
              ),
              itemBuilder: (context, index) {
                final p = pemain[index];
                return Card(
                  color: Colors.white,
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 🖼️ Foto besar pemain
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                          ),
                          child: Image.asset(
                            p['foto']!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // 📋 Info pemain di bawah
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p['nama']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0A1F44),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              p['posisi']!,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0066CC),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'No. ${p['nomor']}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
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
}

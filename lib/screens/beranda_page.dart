import 'package:flutter/material.dart';

import '../widgets/layanan_card.dart';

// SOAL 2a – HALAMAN BERANDA
class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                Icon(Icons.local_hospital, size: 56, color: Colors.teal),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SmartHealth',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Layanan kesehatan terpercaya untuk masyarakat.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Layanan Kesehatan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            LayananCard(
              icon: Icons.medical_services,
              judul: 'Pemeriksaan Umum',
              deskripsi: 'Pemeriksaan kondisi kesehatan pasien',
            ),
            LayananCard(
              icon: Icons.health_and_safety,
              judul: 'Pemeriksaan Gigi',
              deskripsi: 'Pemeriksaan kesehatan gigi dan mulut',
            ),
            LayananCard(
              icon: Icons.favorite,
              judul: 'Konsultasi Kesehatan',
              deskripsi: 'Konsultasi mengenai keluhan kesehatan',
            ),
          ],
        ),
      ),
    );
  }
}

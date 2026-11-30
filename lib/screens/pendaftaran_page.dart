import 'package:flutter/material.dart';


// SOAL 3 

class PendaftaranPage extends StatelessWidget {
  final TextEditingController namaController;
  final TextEditingController usiaController;
  final TextEditingController teleponController;
  final TextEditingController alamatController;
  final TextEditingController keluhanController;

  const PendaftaranPage({
    super.key,
    required this.namaController,
    required this.usiaController,
    required this.teleponController,
    required this.alamatController,
    required this.keluhanController,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Form Pendaftaran Pasien',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pasien',
                      hintText: 'Andi Pratama',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: usiaController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Usia',
                      hintText: '21',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextField(
              controller: teleponController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Nomor Telepon',
                hintText: '081234567890',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: alamatController,
              decoration: const InputDecoration(
                labelText: 'Alamat',
                hintText: 'Jalan Sukajadi, Bandung',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: keluhanController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Keluhan Kesehatan',
                hintText: 'Mengalami demam dan sakit kepala selama dua hari.',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

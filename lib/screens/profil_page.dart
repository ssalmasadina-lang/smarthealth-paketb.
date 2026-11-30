import 'package:flutter/material.dart';

import '../constants/identitas.dart';
import '../widgets/profil_item.dart';

// SOAL 2b – HALAMAN PROFIL
class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.account_circle, size: 110, color: Colors.teal),
            SizedBox(height: 8),
            Text(
              'Profil Mahasiswa',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ProfilItem(
                icon: Icons.person, label: 'Nama', nilai: namaMahasiswa),
            ProfilItem(
                icon: Icons.badge, label: 'NIM', nilai: nimMahasiswa),
            ProfilItem(
                icon: Icons.class_, label: 'Kelas', nilai: kelasMahasiswa),
            ProfilItem(
                icon: Icons.school,
                label: 'Program Studi',
                nilai: prodiMahasiswa),
          ],
        ),
      ),
    );
  }
}

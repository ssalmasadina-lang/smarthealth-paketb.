import 'package:flutter/material.dart';

import 'beranda_page.dart';
import 'pendaftaran_page.dart';
import 'profil_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // SOAL 7 – index menu aktif (0 = Beranda, 1 = Pendaftaran, 2 = Profil)
  int _currentIndex = 0;

  // SOAL 3 TextEditingController
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _usiaController = TextEditingController();
  final TextEditingController _teleponController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _keluhanController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _usiaController.dispose();
    _teleponController.dispose();
    _alamatController.dispose();
    _keluhanController.dispose();
    super.dispose();
  }

  // SOAL 4 
  void _daftarPasien() {
    final lengkap = _namaController.text.trim().isNotEmpty &&
        _usiaController.text.trim().isNotEmpty &&
        _teleponController.text.trim().isNotEmpty &&
        _alamatController.text.trim().isNotEmpty &&
        _keluhanController.text.trim().isNotEmpty;

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    if (!lengkap) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Seluruh data pasien wajib diisi'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    } else {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Pendaftaran pasien berhasil'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  // SOAL 5 – AlertDialog dinamis

  void _batalkanPendaftaran() {
    final nama = _namaController.text.trim();
    final pesan = nama.isEmpty
        ? 'Apakah Anda yakin ingin mengosongkan form pendaftaran?'
        : 'Apakah Anda yakin ingin membatalkan pendaftaran pasien $nama?';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.warning_amber_rounded,
              color: Colors.red, size: 40),
          title: const Text('Konfirmasi Pembatalan'),
          content: Text(pesan),
          actions: [
            OutlinedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('KEMBALI'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                _namaController.clear();
                _usiaController.clear();
                _teleponController.clear();
                _alamatController.clear();
                _keluhanController.clear();
                Navigator.pop(dialogContext);
              },
              child: const Text('YA, BATALKAN'),
            ),
          ],
        );
      },
    );
  }

  // SOAL 6 – BottomAppBar (hanya untuk halaman Pendaftaran)

  Widget _buildBottomAppBar() {
    return BottomAppBar(
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal[700],
                foregroundColor: Colors.white,
              ),
              onPressed: _daftarPasien,
              icon: const Icon(Icons.check_circle),
              label: const Text('Daftar'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: _batalkanPendaftaran,
              icon: const Icon(Icons.close),
              label: const Text('Batalkan'),
            ),
          ),
        ],
      ),
    );
  }

  // SOAL 7 – BottomNavigationBar

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      selectedItemColor: Colors.teal[800],
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
        BottomNavigationBarItem(
            icon: Icon(Icons.assignment), label: 'Pendaftaran'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SOAL 2 – AppBar "SmartHealth"
      appBar: AppBar(
        title: const Text('SmartHealth'),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: IndexedStack(
        index: _currentIndex,
        children: [
          const BerandaPage(),
          PendaftaranPage(
            namaController: _namaController,
            usiaController: _usiaController,
            teleponController: _teleponController,
            alamatController: _alamatController,
            keluhanController: _keluhanController,
          ),
          const ProfilPage(),
        ],
      ),

      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_currentIndex == 1) _buildBottomAppBar(),
          _buildBottomNavigationBar(),
        ],
      ),
    );
  }
}

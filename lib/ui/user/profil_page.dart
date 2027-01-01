import 'package:flutter/material.dart';

import 'edit_profil_page.dart';
import 'tentang_page.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({Key? key}) : super(key: key);

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  static const Color _primaryGreen = Color(0xFF355E2D);

  String _nama = 'Igo Ilham';
  String _email = 'igo.stu@pnc.ac.id';
  String _nomorTelepon = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _headerProfil(),
            const SizedBox(height: 54),
            _menuButton(
              icon: Icons.person,
              label: 'Edit Profil',
              onTap: _bukaEditProfil,
            ),
            const SizedBox(height: 36),
            _menuButton(
              icon: Icons.info,
              label: 'Tentang Kami',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TentangPage()),
                );
              },
            ),
            const SizedBox(height: 96),
            _linkPengelola(),
            const SizedBox(height: 36),
          ],
        ),
      ),
      bottomNavigationBar: _bottomNavBar(),
    );
  }

  Widget _headerProfil() {
    return Container(
      width: double.infinity,
      color: _primaryGreen,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.only(top: 52, bottom: 44),
          child: Column(
            children: [
              // Lingkaran foto profil placeholder
              Container(
                width: 136,
                height: 136,
                decoration: const BoxDecoration(
                  color: Color(0xFFDCDCDC),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                _nama,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _email,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFD5E0D2),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 52),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black, width: 1.0),
          boxShadow: const [
            BoxShadow(
              color: Color(0x2E000000),
              blurRadius: 4,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              child: Row(
                children: [
                  Icon(icon, color: Colors.black, size: 24),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Text(
                      label,
                      style: const TextStyle(
                        color: _primaryGreen,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _linkPengelola() {
    return Center(
      child: GestureDetector(
        onTap: () => _showPesan('Fitur daftar pengelola belum tersedia'),
        child: const Text(
          'Daftar sebagai pengelola?',
          style: TextStyle(
            color: Color(0xFF4CC6D6),
            fontSize: 14.5,
            decoration: TextDecoration.underline,
            decorationColor: Color(0xFF4CC6D6),
          ),
        ),
      ),
    );
  }

  Widget _bottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E5E5), width: 1)),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 6,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(
                iconWidget: const Icon(
                  Icons.home,
                  color: Colors.black,
                  size: 30,
                ),
                label: 'Beranda',
                onTap: () => _showPesan('Halaman Beranda belum tersedia'),
              ),
              _navItem(
                iconWidget: const _ChatBotIcon(),
                label: 'Chat Bot',
                onTap: () => _showPesan('Halaman Chat Bot belum tersedia'),
              ),
              _navItem(
                iconWidget: const Icon(
                  Icons.notifications,
                  color: Colors.black,
                  size: 28,
                ),
                label: 'Notifikasi',
                onTap: () => _showPesan('Halaman Notifikasi belum tersedia'),
              ),
              _navItem(
                iconWidget: const Icon(
                  Icons.account_circle_outlined,
                  color: _primaryGreen,
                  size: 30,
                ),
                label: 'Profil',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required Widget iconWidget,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 30, child: Center(child: iconWidget)),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF7A7A7A),
                fontSize: 11.5,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _bukaEditProfil() async {
    final result =
        await Navigator.push
        (
          context,
          MaterialPageRoute(
            builder: (context) => EditProfilPage(
              nama: _nama,
              email: _email,
              nomorTelepon: _nomorTelepon,
            ),
          ),
        );

    if (result != null && mounted) {
      setState(() {
        _nama = result['nama'] ?? _nama;
        _email = result['email'] ?? _email;
        _nomorTelepon = result['nomorTelepon'] ?? _nomorTelepon;
      });
      _showPesan('Profil berhasil diperbarui');
    }
  }

  void _showPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan), duration: const Duration(seconds: 2)),
    );
  }
}

class _ChatBotIcon extends StatelessWidget {
  const _ChatBotIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      height: 30,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Center(
            child: Icon(Icons.chat_bubble, color: Colors.black, size: 26),
          ),
          Positioned(
            left: 8,
            top: 10,
            child: Row(
              children: const [
                CircleAvatar(radius: 1.5, backgroundColor: Colors.white),
                SizedBox(width: 3.5),
                CircleAvatar(radius: 1.5, backgroundColor: Colors.white),
              ],
            ),
          ),
          Positioned(
            right: 1,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(0.5),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: Colors.black,
                size: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

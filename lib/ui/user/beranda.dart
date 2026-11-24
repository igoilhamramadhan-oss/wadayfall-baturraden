import 'package:flutter/material.dart';
import '../../model/curug.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({Key? key}) : super(key: key);

  @override
  _BerandaPageState createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  int _selectedIndex = 0;
  String _kataKunci = '';

  final List<Curug> daftarCurug = [
    Curug(
      nama: 'Bhumi Bambu',
      status: 'Aman',
      statusColor: const Color(0xFF10B981),
      harga: 'Rp25.000',
      imageUrl:
          'https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?w=400',
    ),
    Curug(
      nama: 'Curug Tebela',
      status: 'Tutup',
      statusColor: const Color(0xFF6B7280),
      harga: 'Rp7.000',
      imageUrl:
          'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=400',
    ),
    Curug(
      nama: 'Curug Jenggala',
      status: 'Bahaya',
      statusColor: const Color(0xFFEF4444),
      harga: 'Rp15.000',
      imageUrl:
          'https://images.unsplash.com/photo-1546587348-d12660c30c50?w=400',
    ),
    Curug(
      nama: 'Curug Telu',
      status: 'Waspada',
      statusColor: const Color(0xFFF59E0B),
      harga: 'Rp5.000',
      imageUrl:
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400',
    ),
    Curug(
      nama: 'Curug Kanesia',
      status: 'Aman',
      statusColor: const Color(0xFF10B981),
      harga: 'Rp5.000',
      imageUrl:
          'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=400',
    ),
    Curug(
      nama: 'Curug Pete',
      status: 'Aman',
      statusColor: const Color(0xFF10B981),
      harga: 'Rp5.000',
      imageUrl:
          'https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?w=400',
    ),
    Curug(
      nama: 'Curug Bayan',
      status: 'Aman',
      statusColor: const Color(0xFF10B981),
      harga: 'Rp5.000',
      imageUrl:
          'https://images.unsplash.com/photo-1546587348-d12660c30c50?w=400',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Curug> hasilPencarian = daftarCurug
        .where((c) => c.nama.toLowerCase().contains(_kataKunci.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF33592E),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Bagian Header Atas
            SizedBox(
              height: 115,
              child: Stack(
                children: [
                  Positioned(
                    right: -15,
                    top: 5,
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.35),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 5,
                    top: 15,
                    child: Container(
                      width: 85,
                      height: 85,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.5),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 24,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Hallo, Igo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(
                            color: Color(0xFFD9D9D9),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Bagian Konten Putih
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFFDFDFD),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(36),
                    topRight: Radius.circular(36),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Banner Selamat Datang
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 22,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF33592E),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Column(
                          children: [
                            Text(
                              'Selamat Datang',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Cek status curug, pesan tiket, dan informasi\nCurug di Baturraden dengan lebih mudah',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12.5,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Kolom Pencarian
                      TextField(
                        onChanged: (value) {
                          setState(() {
                            _kataKunci = value;
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'Cari Curug',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.grey.shade600,
                            size: 26,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide(
                              color: Colors.grey.shade400,
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: const BorderSide(
                              color: Color(0xFF33592E),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),

                      // Kondisi Tampilan Normal vs Sedang Mencari
                      if (_kataKunci.isEmpty) ...[
                        // Judul Section dan Tombol Status
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Rekomendasi Curug',
                              style: TextStyle(
                                color: Color(0xFF33592E),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => Dialog(
                                    backgroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(24),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Center(
                                            child: Text(
                                              'STATUS',
                                              style: TextStyle(
                                                fontSize: 28,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 18),

                                          // Status Aman
                                          const Row(
                                            children: [
                                              Icon(
                                                Icons.circle,
                                                color: Color(0xFF10B981),
                                                size: 16,
                                              ),
                                              SizedBox(width: 8),
                                              Text(
                                                'Aman',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF10B981),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          const Text(
                                            'Cuaca cerah atau berawan, debit air normal, arus tenang, dan aman untuk berenang atau bermain.',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black87,
                                              height: 1.35,
                                            ),
                                          ),
                                          const SizedBox(height: 16),

                                          // Status Waspada
                                          const Row(
                                            children: [
                                              Icon(
                                                Icons.circle,
                                                color: Color(0xFFF59E0B),
                                                size: 16,
                                              ),
                                              SizedBox(width: 8),
                                              Text(
                                                'Waspada',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFFF59E0B),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          const Text(
                                            'Sedang gerimis, cuaca mendung gelap di arah hulu (Gunung Slamet), atau debit air mulai mengalami sedikit peningkatan namun masih dalam batas toleransi.',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black87,
                                              height: 1.35,
                                            ),
                                          ),
                                          const SizedBox(height: 16),

                                          // Status Bahaya
                                          const Row(
                                            children: [
                                              Icon(
                                                Icons.circle,
                                                color: Color(0xFFEF4444),
                                                size: 16,
                                              ),
                                              SizedBox(width: 8),
                                              Text(
                                                'Bahaya',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFFEF4444),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          const Text(
                                            'Hujan deras, debit air meningkat drastis (air bah/keruh), atau arus sangat deras yang berisiko tinggi bagi keselamatan.',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black87,
                                              height: 1.35,
                                            ),
                                          ),
                                          const SizedBox(height: 16),

                                          // Status Tutup
                                          const Row(
                                            children: [
                                              Icon(
                                                Icons.circle,
                                                color: Color(0xFF9CA3AF),
                                                size: 16,
                                              ),
                                              SizedBox(width: 8),
                                              Text(
                                                'Tutup',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF9CA3AF),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          const Text(
                                            'Curug ditutup sementara untuk perbaikan fasilitas, pemulihan pasca-bencana, atau karena sudah di luar jam operasional (misal: malam hari).',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black87,
                                              height: 1.35,
                                            ),
                                          ),
                                          const SizedBox(height: 24),

                                          // Tombol Kembali
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.pop(context);
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 14,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF3F4A22),
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                              ),
                                              child: const Center(
                                                child: Text(
                                                  'Kembali',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE9ED9A),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.grey.shade500,
                                    width: 0.8,
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.info,
                                      size: 15,
                                      color: Colors.black87,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'Status?',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Daftar Semua Curug
                        for (int i = 0; i < daftarCurug.length; i++)
                          ItemCurug(curug: daftarCurug[i]),
                      ] else ...[
                        // Tampilan Hasil Pencarian
                        Text(
                          'Hasil pencarian: $_kataKunci',
                          style: const TextStyle(
                            color: Color(0xFF33592E),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),

                        if (hasilPencarian.isEmpty)
                          const Row(
                            children: [
                              Text(
                                'Tidak ditemukan',
                                style: TextStyle(
                                  color: Color(0xFFEF4444),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(
                                Icons.search_off,
                                color: Color(0xFFEF4444),
                                size: 20,
                              ),
                            ],
                          )
                        else
                          for (int i = 0; i < hasilPencarian.length; i++)
                            ItemCurug(curug: hasilPencarian[i]),

                        const SizedBox(height: 20),

                        // Bagian Rekomendasi Tambahan
                        const Text(
                          'Mungkin Anda juga suka?',
                          style: TextStyle(
                            color: Color(0xFF33592E),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 14),

                        for (int i = 0; i < daftarCurug.length; i++)
                          if (!hasilPencarian.contains(daftarCurug[i]))
                            ItemCurug(curug: daftarCurug[i]),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF33592E),
        unselectedItemColor: Colors.black87,
        selectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded, size: 28),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_rounded, size: 26),
            label: 'Chat Bot',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_rounded, size: 28),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined, size: 28),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class ItemCurug extends StatelessWidget {
  final Curug curug;

  const ItemCurug({Key? key, required this.curug}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Aksi saat card curug diklik (misal pindah ke halaman detail)
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                curug.imageUrl,
                width: 95,
                height: 68,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 95,
                  height: 68,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.image, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    curug.nama,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: curug.statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        curug.status,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: curug.statusColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.payments_outlined,
                        size: 14,
                        color: Colors.black87,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        curug.harga,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

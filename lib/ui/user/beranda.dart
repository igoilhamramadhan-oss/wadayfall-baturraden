import 'package:flutter/material.dart';
import '../../model/curug.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({Key? key}) : super(key: key);

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final _searchTextboxController = TextEditingController();

  int _selectedIndex = 0;
  String _kataKunci = '';

  final List<Curug> daftarCurug = [
    Curug(
      id: 1,
      namaCurug: 'Bhumi Bambu',
      status: 'Aman',
      hargaTiket: 'Rp25.000',
      gambar:
          'https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?w=400',
    ),
    Curug(
      id: 2,
      namaCurug: 'Curug Tebela',
      status: 'Tutup',
      hargaTiket: 'Rp7.000',
      gambar:
          'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=400',
    ),
    Curug(
      id: 3,
      namaCurug: 'Curug Jenggala',
      status: 'Bahaya',
      hargaTiket: 'Rp15.000',
      gambar:
          'https://images.unsplash.com/photo-1546587348-d12660c30c50?w=400',
    ),
    Curug(
      id: 4,
      namaCurug: 'Curug Telu',
      status: 'Waspada',
      hargaTiket: 'Rp5.000',
      gambar:
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400',
    ),
    Curug(
      id: 5,
      namaCurug: 'Curug Kanesia',
      status: 'Aman',
      hargaTiket: 'Rp5.000',
      gambar:
          'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=400',
    ),
    Curug(
      id: 6,
      namaCurug: 'Curug Pete',
      status: 'Aman',
      hargaTiket: 'Rp5.000',
      gambar:
          'https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?w=400',
    ),
    Curug(
      id: 7,
      namaCurug: 'Curug Bayan',
      status: 'Aman',
      hargaTiket: 'Rp5.000',
      gambar:
          'https://images.unsplash.com/photo-1546587348-d12660c30c50?w=400',
    ),
  ];

  @override
  void dispose() {
    _searchTextboxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Curug> hasilPencarian = daftarCurug
        .where(
          (c) => (c.namaCurug ?? '')
              .toLowerCase()
              .contains(_kataKunci.toLowerCase()),
        )
        .toList();

    final List<Curug> rekomendasiLainnya =
        daftarCurug.where((c) => !hasilPencarian.contains(c)).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF33592E),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _headerBeranda(),
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(36),
                  topRight: Radius.circular(36),
                ),
                child: Container(
                  width: double.infinity,
                  color: const Color(0xFFFDFDFD),
                  child: CustomScrollView(
                    slivers: [
                      // 1. Banner Selamat Datang (Ikut tergulung ke atas sampai hilang)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 24, 24, 4),
                          child: _bannerSelamatDatang(),
                        ),
                      ),

                      // 2. Search + Judul Section (Ikut naik lalu menempel/diam di atas)
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: _StickyHeaderDelegate(
                          height: 122,
                          kataKunci: _kataKunci,
                          child: Container(
                            color: const Color(0xFFFDFDFD),
                            padding: const EdgeInsets.fromLTRB(24, 14, 24, 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _searchTextField(),
                                const SizedBox(height: 16),
                                if (_kataKunci.isEmpty)
                                  _headerRekomendasi()
                                else
                                  Text(
                                    'Hasil pencarian: $_kataKunci',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF33592E),
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // 3. Daftar Curug yang bisa di-scroll di bawah header sticky
                      if (_kataKunci.isEmpty)
                        _buildSliverListCurug(daftarCurug)
                      else ...[
                        if (hasilPencarian.isEmpty)
                          const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(24, 4, 24, 16),
                              child: Row(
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
                              ),
                            ),
                          )
                        else
                          _buildSliverListCurug(hasilPencarian),
                        if (rekomendasiLainnya.isNotEmpty) ...[
                          const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(24, 12, 24, 14),
                              child: Text(
                                'Mungkin Anda juga suka?',
                                style: TextStyle(
                                  color: Color(0xFF33592E),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          _buildSliverListCurug(rekomendasiLainnya),
                        ],
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _bottomNavBar(),
    );
  }

  // Helper SliverList Modular untuk Daftar Curug
  Widget _buildSliverListCurug(List<Curug> items) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => ItemCurug(curug: items[index]),
          childCount: items.length,
        ),
      ),
    );
  }

  // Bagian Header Atas
  Widget _headerBeranda() {
    return SizedBox(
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
    );
  }

  // Banner Selamat Datang
  Widget _bannerSelamatDatang() {
    return Container(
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
    );
  }

  // Kolom Pencarian
  Widget _searchTextField() {
    return TextFormField(
      controller: _searchTextboxController,
      keyboardType: TextInputType.text,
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
        suffixIcon: _kataKunci.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.close, color: Colors.grey.shade600),
                onPressed: () {
                  _searchTextboxController.clear();
                  setState(() {
                    _kataKunci = '';
                  });
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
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
    );
  }

  // Judul Rekomendasi Curug & Tombol Status
  Widget _headerRekomendasi() {
    return Row(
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
          onTap: _showStatusDialog,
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
    );
  }

  // Pop-up Dialog Penjelasan Status Curug
  void _showStatusDialog() {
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
            crossAxisAlignment: CrossAxisAlignment.start,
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
              _itemPenjelasanStatus(
                warna: const Color(0xFF10B981),
                judul: 'Aman',
                deskripsi:
                    'Cuaca cerah atau berawan, debit air normal, arus tenang, dan aman untuk berenang atau bermain.',
              ),
              const SizedBox(height: 16),
              _itemPenjelasanStatus(
                warna: const Color(0xFFF59E0B),
                judul: 'Waspada',
                deskripsi:
                    'Sedang gerimis, cuaca mendung gelap di arah hulu (Gunung Slamet), atau debit air mulai mengalami sedikit peningkatan namun masih dalam batas toleransi.',
              ),
              const SizedBox(height: 16),
              _itemPenjelasanStatus(
                warna: const Color(0xFFEF4444),
                judul: 'Bahaya',
                deskripsi:
                    'Hujan deras, debit air meningkat drastis (air bah/keruh), atau arus sangat deras yang berisiko tinggi bagi keselamatan.',
              ),
              const SizedBox(height: 16),
              _itemPenjelasanStatus(
                warna: const Color(0xFF9CA3AF),
                judul: 'Tutup',
                deskripsi:
                    'Curug ditutup sementara untuk perbaikan fasilitas, pemulihan pasca-bencana, atau karena sudah di luar jam operasional (misal: malam hari).',
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3F4A22),
                    borderRadius: BorderRadius.circular(14),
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
  }

  Widget _itemPenjelasanStatus({
    required Color warna,
    required String judul,
    required String deskripsi,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.circle, color: warna, size: 16),
            const SizedBox(width: 8),
            Text(
              judul,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: warna,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          deskripsi,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
            height: 1.35,
          ),
        ),
      ],
    );
  }

  // Navigasi Bawah
  Widget _bottomNavBar() {
    return BottomNavigationBar(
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
    );
  }
}

// Delegate untuk menahan (Sticky/Pin) Search Bar & Judul Rekomendasi saat di-scroll
class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final String kataKunci;
  final Widget child;

  _StickyHeaderDelegate({
    required this.height,
    required this.kataKunci,
    required this.child,
  });

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) {
    return kataKunci != oldDelegate.kataKunci || height != oldDelegate.height;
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
                curug.gambar ?? '',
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
                    curug.namaCurug ?? '-',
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
                        curug.status ?? '-',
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
                        curug.hargaTiket ?? '-',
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
import 'package:flutter/material.dart';
import '../../model/curug.dart';
import '../../widget/status_dialog.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({Key? key}) : super(key: key);

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedNavIndex = 0;

  // Data sementara dengan angka polos (nanti diganti hasil dari API)
  final List<Curug> _semuaCurug = [
    Curug(id: 1, namaCurug: 'Bhumi Bambu', status: 'Aman', hargaTiket: '25000'),
    Curug(id: 2, namaCurug: 'Curug Tebela', status: 'Tutup', hargaTiket: '7000'),
    Curug(id: 3, namaCurug: 'Curug Jenggala', status: 'Bahaya', hargaTiket: '15000'),
    Curug(id: 4, namaCurug: 'Curug Telu', status: 'Waspada', hargaTiket: '5000'),
    Curug(id: 5, namaCurug: 'Curug Kanesia', status: 'Aman', hargaTiket: '5000'),
    Curug(id: 6, namaCurug: 'Curug Pete', status: 'Aman', hargaTiket: '5000'),
    Curug(id: 7, namaCurug: 'Curug Bayan', status: 'Aman', hargaTiket: '5000'),
  ];

  String _kataKunci = '';
  List<Curug> _hasilPencarian = [];
  List<Curug> _rekomendasiLainnya = [];

  @override
  void initState() {
    super.initState();
    _hasilPencarian = _semuaCurug;
  }

  // Memfilter data curug setiap kali teks di kolom pencarian berubah
  void _cariCurug(String input) {
    final query = input.trim().toLowerCase();
    setState(() {
      _kataKunci = input.trim();
      if (query.isEmpty) {
        _hasilPencarian = _semuaCurug;
        _rekomendasiLainnya = [];
      } else {
        _hasilPencarian = _semuaCurug.where((curug) {
          final nama = (curug.namaCurug ?? '').toLowerCase();
          return nama.contains(query);
        }).toList();

        // Ambil maksimal 3 curug lain yang tidak masuk hasil pencarian
        _rekomendasiLainnya = _semuaCurug
            .where((curug) => !_hasilPencarian.contains(curug))
            .take(3)
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sedangMencari = _kataKunci.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFF3A6132),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _header(),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFFAFAFA),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(28)),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _bannerSelamatDatang(),
                        const SizedBox(height: 16),
                        _kolomPencarian(),
                        const SizedBox(height: 20),
                        if (!sedangMencari) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _judulBagian('Rekomendasi Curug'),
                              _tombolStatus(),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _daftarCurug(_semuaCurug.take(4).toList()),
                        ] else ...[
                          _judulBagian(
                            'Hasil pencarian: ${_kataKunci.toLowerCase()}',
                            ukuran: 16,
                          ),
                          const SizedBox(height: 10),
                          if (_hasilPencarian.isEmpty)
                            _pesanTidakDitemukan()
                          else
                            _daftarCurug(_hasilPencarian),
                          if (_rekomendasiLainnya.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            _judulBagian('Mungkin Anda juga suka?', ukuran: 16),
                            const SizedBox(height: 10),
                            _daftarCurug(_rekomendasiLainnya),
                          ],
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _bottomNav(),
    );
  }

  // Header hijau bagian atas dengan sapaan dan hiasan lingkaran
  Widget _header() {
    return ClipRect(
      child: SizedBox(
        height: 92,
        width: double.infinity,
        child: Stack(
          children: [
            Positioned(
              right: -28,
              top: -18,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0x55FFFFFF),
                    width: 1.5,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 2,
              top: 12,
              child: Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0x77FFFFFF),
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const Positioned(
              left: 20,
              bottom: 20,
              child: Text(
                'Hallo, Igo',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Banner "Selamat Datang"
  Widget _bannerSelamatDatang() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF3A6132),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Text(
            'Selamat Datang',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Cek status curug, pesan tiket, dan informasi Curug di Baturraden dengan lebih mudah',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFE5E7EB),
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }

  // Kolom pencarian dengan ikon kaca pembesar dan tombol hapus (X)
  Widget _kolomPencarian() {
    return TextField(
      controller: _searchController,
      onChanged: _cariCurug,
      decoration: InputDecoration(
        hintText: 'Cari Curug',
        prefixIcon: const Icon(Icons.search, color: Colors.black54),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  _cariCurug('');
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF3A6132), width: 1.5),
        ),
      ),
    );
  }

  Widget _judulBagian(String teks, {double ukuran = 18}) {
    return Text(
      teks,
      style: TextStyle(
        fontSize: ukuran,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF3F522B),
      ),
    );
  }

  // Tombol pill kuning "Status?" di sebelah kanan judul Rekomendasi Curug
  Widget _tombolStatus() {
    return GestureDetector(
      onTap: _tampilkanDialogStatus,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFE7DE66),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.info_outline, size: 13, color: Colors.black87),
            SizedBox(width: 4),
            Text(
              'Status?',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Menampilkan pop-up penjelasan status
  void _tampilkanDialogStatus() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) => const StatusDialog(),
    );
  }

  Widget _pesanTidakDitemukan() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            'Tidak ditemukan',
            style: TextStyle(
              color: Colors.red,
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 6),
          Icon(Icons.search_off, color: Colors.red, size: 20),
        ],
      ),
    );
  }

  Widget _daftarCurug(List<Curug> list) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: list.length,
      itemBuilder: (context, i) => ItemCurug(curug: list[i]),
    );
  }

  // Navigasi bawah (tab lain nanti disambungkan dengan halaman teman tim)
  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedNavIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF3A6132),
      unselectedItemColor: Colors.black87,
      onTap: (index) {
        setState(() {
          _selectedNavIndex = index;
        });
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline),
          label: 'Chat Bot',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications_none),
          label: 'Notifikasi',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle_outlined),
          label: 'Profil',
        ),
      ],
    );
  }
}

// Pemisahan tampilan 1 kartu curug ke class StatelessWidget tersendiri
class ItemCurug extends StatelessWidget {
  final Curug curug;

  const ItemCurug({Key? key, required this.curug}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Sementara tampilkan SnackBar dulu.
        // Di Tahap 4 baris ini diganti Navigator.push ke CurugDetailPage.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Kamu memilih ${curug.namaCurug ?? "-"}'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Card(
        color: Colors.white,
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              // Placeholder gambar (nanti bisa diganti Image.network / Image.asset)
              Container(
                width: 88,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCE8D8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.water,
                  color: Color(0xFF3A6132),
                  size: 32,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      curug.namaCurug ?? '-',
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: curug.statusColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          curug.status ?? '-',
                          style: TextStyle(
                            color: curug.statusColor,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.confirmation_number_outlined,
                          size: 15,
                          color: Colors.black54,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          curug.hargaFormat,
                          style: const TextStyle(fontSize: 12.5),
                        ),
                      ],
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
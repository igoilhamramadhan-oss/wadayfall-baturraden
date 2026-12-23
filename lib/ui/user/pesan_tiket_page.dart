import 'package:flutter/material.dart';
import '../../model/curug.dart';
import 'metode_pembayaran_page.dart';

class PesanTiketPage extends StatefulWidget {
  final Curug curug;

  const PesanTiketPage({Key? key, required this.curug}) : super(key: key);

  @override
  State<PesanTiketPage> createState() => _PesanTiketPageState();
}

class _PesanTiketPageState extends State<PesanTiketPage> {
  late DateTime _hariIni;
  late DateTime _tanggalDipilih;
  int _jumlahTiket = 1;

  static const List<String> _namaBulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    // Hanya mengambil tahun, bulan, dan tanggal (tanpa jam/menit)
    _hariIni = DateTime(now.year, now.month, now.day);
    _tanggalDipilih = _hariIni;
  }

  // Menghitung total harga otomatis setiap kali jumlah tiket berubah
  int get _totalHarga => widget.curug.hargaAngka * _jumlahTiket;

  // Format tanggal menjadi teks Indonesia (contoh: "23 Desember 2026")
  String get _tanggalFormat =>
      '${_tanggalDipilih.day} ${_namaBulan[_tanggalDipilih.month - 1]} ${_tanggalDipilih.year}';

  void _tambahTiket() {
    setState(() {
      _jumlahTiket++;
    });
  }

  void _kurangTiket() {
    if (_jumlahTiket > 1) {
      setState(() {
        _jumlahTiket--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Pilih Tanggal & Jumlah',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _kartuRingkasanCurug(),
            const SizedBox(height: 22),
            _bagianTanggal(),
            const SizedBox(height: 22),
            _bagianJumlahTiket(),
          ],
        ),
      ),
      bottomNavigationBar: _bagianTotalDanTombol(),
    );
  }

  // Kartu ringkasan curug yang sedang dipilih 
  Widget _kartuRingkasanCurug() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFFDCE8D8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.water,
              color: Color(0xFF3A6132),
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.curug.namaCurug ?? '-',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Kawasan Wisata Baturraden, Banyumas',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: widget.curug.statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      widget.curug.status ?? '-',
                      style: TextStyle(
                        fontSize: 12,
                        color: widget.curug.statusColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Kalender pemilihan tanggal kunjungan
  Widget _bagianTanggal() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Tanggal Kunjungan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Text(
              _tanggalFormat,
              style: const TextStyle(
                fontSize: 12.5,
                color: Color(0xFF3A6132),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF3A6132),
                onPrimary: Colors.white,
                onSurface: Colors.black87,
              ),
            ),
            child: CalendarDatePicker(
              initialDate: _tanggalDipilih,
              firstDate: _hariIni,
              lastDate: DateTime(_hariIni.year + 1, _hariIni.month, _hariIni.day),
              onDateChanged: (DateTime tanggalBaru) {
                setState(() {
                  _tanggalDipilih = tanggalBaru;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  // Atur jumlah tiket dengan tombol - dan +
  Widget _bagianJumlahTiket() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Jumlah Tiket',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.confirmation_number_outlined,
                color: Colors.black87,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Tiket Masuk',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.curug.hargaFormat,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              _tombolCounter(
                icon: Icons.remove,
                onTap: _jumlahTiket > 1 ? _kurangTiket : null,
              ),
              SizedBox(
                width: 36,
                child: Text(
                  '$_jumlahTiket',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _tombolCounter(
                icon: Icons.add,
                onTap: _tambahTiket,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Tombol kotak kecil untuk - dan +
  Widget _tombolCounter({
    required IconData icon,
    required VoidCallback? onTap,
  }) {
    final aktif = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: aktif ? Colors.white : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: aktif ? const Color(0xFF3F522B) : const Color(0xFFD1D5DB),
          ),
        ),
        child: Icon(
          icon,
          size: 16,
          color: aktif ? const Color(0xFF3F522B) : Colors.black26,
        ),
      ),
    );
  }

  Widget _bagianTotalDanTombol() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    Curug.formatRupiah(_totalHarga),
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3A6132),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MetodePembayaranPage(
                          curug: widget.curug,
                          tanggal: _tanggalFormat,
                          jumlahTiket: _jumlahTiket,
                          totalHarga: _totalHarga,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Beli Sekarang',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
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
}
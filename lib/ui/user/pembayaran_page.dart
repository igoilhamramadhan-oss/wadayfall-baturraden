import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../model/pesanan.dart';

class PembayaranPage extends StatefulWidget {
  final Pesanan pesanan;

  const PembayaranPage({Key? key, required this.pesanan}) : super(key: key);

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  String _bankTerpilih = 'BNI';
  String _ewalletTerpilih = 'GoPay';
  late String _batasWaktu;

  // Data nomor sementara (nanti diganti nomor VA/rekening dari API backend)
  static const Map<String, String> _nomorVaBank = {
    'BNI': '8808 0812 3456 7890',
    'BCA': '3901 0812 3456 7890',
    'BRI': '1280 0812 3456 7890',
    'Mandiri': '8950 0812 3456 7890',
  };

  static const Map<String, String> _nomorEwallet = {
    'GoPay': '0812-3456-7890',
    'ShopeePay': '0812-3456-7890',
    'Dana': '0812-3456-7890',
    'OVO': '0812-3456-7890',
  };

  @override
  void initState() {
    super.initState();
    // Batas bayar sementara: 1 jam dari waktu halaman dibuka
    final batas = DateTime.now().add(const Duration(hours: 1));
    final jam = batas.hour.toString().padLeft(2, '0');
    final menit = batas.minute.toString().padLeft(2, '0');
    _batasWaktu = '$jam:$menit WIB';
  }

  // Menyalin nomor VA / e-wallet ke clipboard HP (tanpa package tambahan)
  Future<void> _salinNomor(String nomor, String label) async {
    final bersih = nomor.replaceAll(RegExp(r'[\s-]'), '');
    await Clipboard.setData(ClipboardData(text: bersih));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label berhasil disalin'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final metode = widget.pesanan.metodePembayaran;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Pembayaran',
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
            _bannerBatasWaktu(),
            const SizedBox(height: 16),
            _kartuTotalDanRingkasan(),
            const SizedBox(height: 20),

            // Tampilan berubah mengikuti metode yang dipilih di Tahap 6
            if (metode == 'Bank Transfer')
              _tampilanBankTransfer()
            else if (metode == 'E-Wallet')
              _tampilanEWallet()
            else
              _tampilanQris(),
          ],
        ),
      ),
      bottomNavigationBar: _tombolSelesai(),
    );
  }

  // Penanda batas waktu pembayaran
  Widget _bannerBatasWaktu() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFED7AA)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.access_time,
            color: Color(0xFFD97706),
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Selesaikan pembayaran sebelum $_batasWaktu',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF92400E),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Kartu total bayar dan detail singkat pesanan
  Widget _kartuTotalDanRingkasan() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Pembayaran',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            widget.pesanan.totalFormat,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3F522B),
            ),
          ),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          _barisInfo('Destinasi', widget.pesanan.curug.namaCurug ?? '-'),
          _barisInfo('Tanggal', widget.pesanan.tanggal),
          _barisInfo('Jumlah Tiket', '${widget.pesanan.jumlahTiket} Tiket'),
          _barisInfo('Metode', widget.pesanan.metodePembayaran, bold: true),
        ],
      ),
    );
  }

  Widget _barisInfo(String label, String nilai, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ),
          Expanded(
            child: Text(
              nilai,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 13,
                fontWeight: bold ? FontWeight.bold : FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Kondisi 1: Bank Transfer
  Widget _tampilanBankTransfer() {
    final nomorVa = _nomorVaBank[_bankTerpilih] ?? '-';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pilih Bank Tujuan',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _pilihanChip(
          daftarOpsi: _nomorVaBank.keys.toList(),
          opsiAktif: _bankTerpilih,
          onPilih: (nilai) => setState(() => _bankTerpilih = nilai),
        ),
        const SizedBox(height: 16),
        _kartuNomorTujuan(
          judul: 'Virtual Account $_bankTerpilih',
          nomor: nomorVa,
          keterangan: 'a.n. Wadayfall Baturraden',
          labelSalin: 'Nomor VA',
        ),
        const SizedBox(height: 20),
        const Text(
          'Cara Pembayaran',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _daftarLangkah([
          'Buka aplikasi mobile banking atau ATM $_bankTerpilih.',
          'Pilih menu Transfer ke Virtual Account.',
          'Masukkan nomor VA $nomorVa lalu periksa nominal (${widget.pesanan.totalFormat}).',
          'Konfirmasi transaksi dan simpan bukti pembayaran.',
          'Kembali ke aplikasi lalu tekan tombol Selesai.',
        ]),
      ],
    );
  }

  // Kondisi 2: E-Wallet
  Widget _tampilanEWallet() {
    final nomorTujuan = _nomorEwallet[_ewalletTerpilih] ?? '-';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pilih E-Wallet',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _pilihanChip(
          daftarOpsi: _nomorEwallet.keys.toList(),
          opsiAktif: _ewalletTerpilih,
          onPilih: (nilai) => setState(() => _ewalletTerpilih = nilai),
        ),
        const SizedBox(height: 16),
        _kartuNomorTujuan(
          judul: 'Nomor $_ewalletTerpilih',
          nomor: nomorTujuan,
          keterangan: 'a.n. Wadayfall Baturraden',
          labelSalin: 'Nomor $_ewalletTerpilih',
        ),
        const SizedBox(height: 20),
        const Text(
          'Cara Pembayaran',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _daftarLangkah([
          'Buka aplikasi $_ewalletTerpilih di HP kamu.',
          'Pilih menu Kirim atau Transfer ke sesama pengguna.',
          'Masukkan nomor $nomorTujuan dengan nominal ${widget.pesanan.totalFormat}.',
          'Selesaikan pembayaran dengan PIN kamu.',
          'Kembali ke aplikasi lalu tekan tombol Selesai.',
        ]),
      ],
    );
  }

  // Kondisi 3: QRIS
  Widget _tampilanQris() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Scan Kode QRIS',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Column(
            children: [
              const Text(
                'Wadayfall Baturraden',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Nominal: ${widget.pesanan.totalFormat}',
                style: const TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 16),
              // Placeholder QR (nanti diganti Image.asset / QR dinamis dari API)
              Container(
                width: 210,
                height: 210,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFD1D5DB)),
                ),
                child: const Icon(
                  Icons.qr_code_2,
                  size: 170,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Mendukung semua aplikasi mobile banking & e-wallet berlogo QRIS',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Cara Pembayaran',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _daftarLangkah([
          'Simpan screenshot atau tampilkan kode QRIS di atas.',
          'Buka aplikasi mobile banking atau e-wallet yang mendukung QRIS.',
          'Scan atau pilih gambar QRIS dari galeri.',
          'Pastikan nama merchant Wadayfall Baturraden dan nominal sesuai.',
          'Selesaikan pembayaran lalu tekan tombol Selesai.',
        ]),
      ],
    );
  }

  // Barisan tombol pilihan bank / e-wallet yang rapi jika layar sempit
  Widget _pilihanChip({
    required List<String> daftarOpsi,
    required String opsiAktif,
    required ValueChanged<String> onPilih,
  }) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: daftarOpsi.map((opsi) {
        final aktif = opsi == opsiAktif;
        return ChoiceChip(
          label: Text(opsi),
          selected: aktif,
          selectedColor: const Color(0xFFDCE8D8),
          backgroundColor: Colors.white,
          labelStyle: TextStyle(
            color: aktif ? const Color(0xFF3A6132) : Colors.black87,
            fontWeight: aktif ? FontWeight.bold : FontWeight.w500,
          ),
          side: BorderSide(
            color: aktif ? const Color(0xFF3A6132) : const Color(0xFFD1D5DB),
          ),
          onSelected: (_) => onPilih(opsi),
        );
      }).toList(),
    );
  }

  // Kotak nomor Virtual Account / E-Wallet beserta tombol Salin
  Widget _kartuNomorTujuan({
    required String judul,
    required String nomor,
    required String keterangan,
    required String labelSalin,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD1D5DB)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(fontSize: 12.5, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  nomor,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  keterangan,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          TextButton.icon(
            onPressed: () => _salinNomor(nomor, labelSalin),
            icon: const Icon(Icons.copy, size: 16),
            label: const Text('Salin'),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF3A6132),
            ),
          ),
        ],
      ),
    );
  }

  // Daftar langkah pembayaran bernomor
  Widget _daftarLangkah(List<String> langkah) {
    return Column(
      children: List.generate(langkah.length, (i) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFDCE8D8),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${i + 1}',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3F522B),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  langkah[i],
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // Tombol Selesai yang menempel di bawah layar
  Widget _tombolSelesai() {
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
          child: SizedBox(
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
                // Sementara tampilkan SnackBar dulu.
                // Di Tahap 8 diganti Navigator.pushReplacement ke StatusPembayaranPage
                // agar user tidak bisa kembali ke halaman bayar lewat tombol Back.
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Konfirmasi ${widget.pesanan.metodePembayaran} • ${widget.pesanan.totalFormat}',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: const Text(
                'Selesai',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
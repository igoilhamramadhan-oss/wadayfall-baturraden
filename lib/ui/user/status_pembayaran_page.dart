import 'package:flutter/material.dart';
import '../../model/pesanan.dart';
import 'beranda.dart';

class StatusPembayaranPage extends StatelessWidget {
  final Pesanan pesanan;

  const StatusPembayaranPage({Key? key, required this.pesanan})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool berhasil = pesanan.isBerhasil;
    final Color warnaUtama =
        berhasil ? const Color(0xFF10B981) : const Color(0xFFD97706);
    final Color warnaLatarIkon =
        berhasil ? const Color(0xFFD1FAE5) : const Color(0xFFFFF7ED);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Status Pembayaran',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            _bagianIkonDanJudul(berhasil, warnaUtama, warnaLatarIkon),
            if (berhasil) ...[
              const SizedBox(height: 24),
              _kartuKodeBooking(),
            ],
            const SizedBox(height: 24),
            _kartuRingkasanTransaksi(berhasil, warnaUtama, warnaLatarIkon),
          ],
        ),
      ),
      bottomNavigationBar: _tombolKembali(context),
    );
  }

  // Ikon status, judul utama, dan keterangan singkat
  Widget _bagianIkonDanJudul(
    bool berhasil,
    Color warnaUtama,
    Color warnaLatarIkon,
  ) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: warnaLatarIkon,
            shape: BoxShape.circle,
          ),
          child: Icon(
            berhasil ? Icons.check_circle : Icons.access_time_filled,
            size: 56,
            color: warnaUtama,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          berhasil ? 'Pembayaran Berhasil!' : 'Menunggu Pembayaran',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          berhasil
              ? 'Tiket kamu sudah terkonfirmasi. Tunjukkan kode booking di bawah saat tiba di lokasi curug.'
              : 'Transaksi kamu belum terkonfirmasi. Silakan selesaikan pembayaran atau cek kembali beberapa saat lagi.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.black54,
            height: 1.45,
          ),
        ),
      ],
    );
  }

  // Kartu kode booking khusus saat status pembayaran berhasil
  Widget _kartuKodeBooking() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F7F1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF3F522B)),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.confirmation_number_outlined,
                size: 18,
                color: Color(0xFF3F522B),
              ),
              SizedBox(width: 6),
              Text(
                'Kode Booking',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF3F522B),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            pesanan.kodeBooking ?? '-',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: Color(0xFF3F522B),
            ),
          ),
        ],
      ),
    );
  }

  // Ringkasan rincian transaksi
  Widget _kartuRingkasanTransaksi(
    bool berhasil,
    Color warnaUtama,
    Color warnaLatarIkon,
  ) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Detail Transaksi',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: warnaLatarIkon,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  pesanan.statusPembayaran,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: warnaUtama,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          _barisInfo('Destinasi', pesanan.curug.namaCurug ?? '-'),
          _barisInfo('Tanggal Kunjungan', pesanan.tanggal),
          _barisInfo('Jumlah Tiket', '${pesanan.jumlahTiket} Tiket'),
          _barisInfo('Metode Pembayaran', pesanan.metodePembayaran),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Pembayaran',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                pesanan.totalFormat,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3F522B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _barisInfo(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ),
          Expanded(
            child: Text(
              nilai,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Tombol Kembali ke Beranda (menghapus riwayat halaman pemesanan)
  Widget _tombolKembali(BuildContext context) {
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
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BerandaPage(),
                  ),
                  (route) => false,
                );
              },
              child: const Text(
                'Kembali ke Beranda',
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
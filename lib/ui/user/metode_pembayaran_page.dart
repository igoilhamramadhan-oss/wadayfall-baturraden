import 'package:flutter/material.dart';
import '../../model/curug.dart';
import '../../model/pesanan.dart';

class MetodePembayaranPage extends StatefulWidget {
  final Curug curug;
  final String tanggal;
  final int jumlahTiket;
  final int totalHarga;

  const MetodePembayaranPage({
    Key? key,
    required this.curug,
    required this.tanggal,
    required this.jumlahTiket,
    required this.totalHarga,
  }) : super(key: key);

  @override
  State<MetodePembayaranPage> createState() => _MetodePembayaranPageState();
}

class _MetodePembayaranPageState extends State<MetodePembayaranPage> {
  // Pilihan bawaan saat halaman pertama dibuka
  String _metodeTerpilih = 'Bank Transfer';

  // Biaya admin sesuai desain (ubah menjadi 0 jika tidak memakai biaya admin)
  static const int _biayaAdmin = 2000;

  int get _totalPembayaran => widget.totalHarga + _biayaAdmin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Metode Pembayaran',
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
            _pilihanMetode(),
            const SizedBox(height: 24),
            _ringkasanPesanan(),
          ],
        ),
      ),
      bottomNavigationBar: _tombolBeli(),
    );
  }

  // Daftar 3 pilihan metode pembayaran
  Widget _pilihanMetode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pilih Metode Pembayaran',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        _kartuMetode(
          ikon: Icons.account_balance,
          nama: 'Bank Transfer',
          subjudul: 'BCA, BNI, BRI, Mandiri',
        ),
        const SizedBox(height: 10),
        _kartuMetode(
          ikon: Icons.account_balance_wallet_outlined,
          nama: 'E-Wallet',
          subjudul: 'GoPay, ShopeePay, Dana, Ovo',
        ),
        const SizedBox(height: 10),
        _kartuMetode(
          ikon: Icons.qr_code_2,
          nama: 'QRIS',
          subjudul: 'Scan kode QR',
        ),
      ],
    );
  }

  // Satu kartu pilihan metode pembayaran
  Widget _kartuMetode({
    required IconData ikon,
    required String nama,
    required String subjudul,
  }) {
    final bool terpilih = _metodeTerpilih == nama;

    return GestureDetector(
      onTap: () {
        setState(() {
          _metodeTerpilih = nama;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: terpilih
                ? const Color(0xFF3F522B)
                : const Color(0xFFD1D5DB),
            width: terpilih ? 1.5 : 1,
          ),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 4,
          ),
          leading: Icon(
            ikon,
            color: Colors.black87,
            size: 26,
          ),
          title: Text(
            nama,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          subtitle: Text(
            subjudul,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
          trailing: Icon(
            terpilih ? Icons.check_circle : Icons.radio_button_unchecked,
            color: terpilih ? const Color(0xFF3F522B) : Colors.black54,
            size: 22,
          ),
        ),
      ),
    );
  }

  // Ringkasan rincian pesanan dan total pembayaran
  Widget _ringkasanPesanan() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ringkasan Pesanan',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Container(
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
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.curug.namaCurug ?? '-',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${widget.jumlahTiket} Tiket • ${widget.tanggal}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    Curug.formatRupiah(widget.totalHarga),
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Biaya Admin',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                  Text(
                    Curug.formatRupiah(_biayaAdmin),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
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
                    Curug.formatRupiah(_totalPembayaran),
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Tombol Beli Sekarang yang menempel di bawah layar
  Widget _tombolBeli() {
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
                // Bungkus semua data menjadi 1 objek Pesanan
                final pesanan = Pesanan(
                  curug: widget.curug,
                  tanggal: widget.tanggal,
                  jumlahTiket: widget.jumlahTiket,
                  totalHarga: _totalPembayaran,
                  metodePembayaran: _metodeTerpilih,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Metode: ${pesanan.metodePembayaran} • Total: ${pesanan.totalFormat}',
                    ),
                    duration: const Duration(seconds: 2),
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
        ),
      ),
    );
  }
}
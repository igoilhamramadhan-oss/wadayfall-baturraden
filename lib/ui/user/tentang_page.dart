import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TentangPage extends StatelessWidget {
  const TentangPage({Key? key}) : super(key: key);

  static const Color _primaryGreen = Color(0xFF31582B);
  static const Color _borderGrey = Color(0xFFA29F9F);

  static const String _deskripsi =
      'Wadayfall Baturraden merupakan sistem informasi berbasis website yang memudahkan pengunjung memperoleh informasi wisata Curug, melakukan pemesanan tiket, memilih tanggal kunjungan, serta melakukan pembayaran secara online melalui QRIS atau Virtual Account. Setelah pembayaran berhasil, pengunjung akan mendapatkan e-tiket sebagai bukti pemesanan.';

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final cardWidth = screenWidth * 0.703;
    final logoWidth = screenWidth * 0.34;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            _appBarTentangKami(context, screenHeight),
            Expanded(
              child: SingleChildScrollView(
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      SizedBox(height: screenHeight * 0.048),
                      _logoAplikasi(logoWidth),
                      const SizedBox(height: 12),
                      const Text(
                        'Wadayfall Baturraden',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.032),
                      _cardDeskripsi(cardWidth),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // AppBar hijau dengan tombol kembali & judul "Tentang Kami"
  Widget _appBarTentangKami(BuildContext context, double screenHeight) {
    return Container(
      width: double.infinity,
      height: screenHeight * 0.150,
      color: _primaryGreen,
      child: SafeArea(
        bottom: false,
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 14, right: 16),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(width: 4),
                const Text(
                  'Tentang Kami',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Logo Wadayfall Baturraden yang diekstrak langsung dari desain Figma
  Widget _logoAplikasi(double width) {
    return Image.asset(
      'assets/images/logo_wadayfall.png',
      width: width,
      fit: BoxFit.contain,
    );
  }

  // Card deskripsi dengan border abu & drop shadow sesuai Figma
  Widget _cardDeskripsi(double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _borderGrey, width: 1.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: const Text(
        _deskripsi,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.black,
          fontSize: 16,
          height: 1.55,
          fontWeight: FontWeight.w400,
          // Sesuai tampilan Figma (bergaris bawah).
          // Hapus baris decoration jika garis bawah tidak diinginkan.
          decoration: TextDecoration.underline,
          decorationColor: Colors.black,
        ),
      ),
    );
  }
}

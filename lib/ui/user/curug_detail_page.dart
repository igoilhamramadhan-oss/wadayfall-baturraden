import 'package:flutter/material.dart';
import '../../model/curug.dart';

class CurugDetailPage extends StatelessWidget {
  final Curug curug;

  const CurugDetailPage({Key? key, required this.curug}) : super(key: key);


  static const Map<String, Map<String, String>> _detailSementara = {
    'Bhumi Bambu': {
      'lokasi':
          'Dusun II, Karangsalam, Kec. Baturraden, Kabupaten Banyumas, Jawa Tengah 53151',
      'jam': '08.00 - 17.00 WIB',
      'tentang':
          'Bhumi Bambu Baturraden merupakan destinasi yang mengusung konsep wisata alam, bambu, dan budaya lokal di kawasan Baturraden, Banyumas. Tempat ini menawarkan suasana yang asri dan tenang, dengan pemanfaatan bambu sebagai bagian dari arsitektur dan lingkungan.',
    },
  };

  @override
  Widget build(BuildContext context) {
    final detail = _detailSementara[curug.namaCurug] ??
        const {
          'lokasi': 'Kawasan Wisata Baturraden, Kabupaten Banyumas, Jawa Tengah',
          'jam': '08.00 - 17.00 WIB',
          'tentang':
              'Destinasi wisata alam curug yang asri di kawasan Baturraden. Cocok untuk bersantai dan menikmati suasana sejuk pegunungan.',
        };

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _heroGambar(context),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoUtama(detail['lokasi']!, detail['jam']!),
                  const SizedBox(height: 16),
                  _galeriFoto(),
                  const SizedBox(height: 20),
                  _bagianTentang(detail['tentang']!),
                  const SizedBox(height: 20),
                  _bagianHargaTiket(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _tombolBeli(context),
    );
  }

  // Foto utama di bagian atas dengan tombol kembali melayang
  Widget _heroGambar(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 280,
          width: double.infinity,
          color: const Color(0xFFDCE8D8),
          child: const Icon(
            Icons.landscape,
            size: 84,
            color: Color(0xFF3A6132),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Nama curug, alamat, jam operasional, dan indikator status
  Widget _infoUtama(String lokasi, String jam) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          curug.namaCurug ?? '-',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          lokasi,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          jam,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              width: 9,
              height: 9,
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
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Barisan 3 foto kecil (galeri)
  Widget _galeriFoto() {
    return Row(
      children: [
        _kotakFoto(),
        const SizedBox(width: 10),
        _kotakFoto(),
        const SizedBox(width: 10),
        _kotakFoto(),
      ],
    );
  }

  Widget _kotakFoto() {
    return Expanded(
      child: Container(
        height: 82,
        decoration: BoxDecoration(
          color: const Color(0xFFE6EFE2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(
          Icons.image_outlined,
          color: Color(0xFF3A6132),
          size: 28,
        ),
      ),
    );
  }

  // Deskripsi tentang curug
  Widget _bagianTentang(String tentang) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tentang',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          tentang,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.black87,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  // Kartu informasi harga tiket
  Widget _bagianHargaTiket() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Harga Tiket',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.confirmation_number_outlined,
                color: Colors.black87,
                size: 22,
              ),
              const SizedBox(width: 10),
              const Text(
                'Tiket Masuk',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                '${curug.hargaFormat}/orang',
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Tombol Beli Sekarang yang menempel di bagian bawah layar
  Widget _tombolBeli(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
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
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('Lanjut pesan tiket ${curug.namaCurug ?? "-"}'),
                    duration: const Duration(seconds: 1),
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
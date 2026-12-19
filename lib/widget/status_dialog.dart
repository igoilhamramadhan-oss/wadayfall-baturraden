import 'package:flutter/material.dart';

class StatusDialog extends StatelessWidget {
  const StatusDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: _isiDialog(context),
    );
  }

  Widget _isiDialog(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'STATUS',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _itemStatus(
              warna: const Color(0xFF10B981),
              judul: 'Aman',
              keterangan:
                  'Cuaca cerah atau berawan, debit air normal, arus tenang, dan aman untuk berenang atau bermain.',
            ),
            _itemStatus(
              warna: const Color(0xFFF59E0B),
              judul: 'Waspada',
              keterangan:
                  'Sedang gerimis, cuaca mendung gelap di arah hulu (Gunung Slamet), atau debit air mulai mengalami sedikit peningkatan namun masih dalam batas toleransi.',
            ),
            _itemStatus(
              warna: const Color(0xFFEF4444),
              judul: 'Bahaya',
              keterangan:
                  'Hujan deras, debit air meningkat drastis (air bah/keruh), atau arus sangat deras yang berisiko tinggi bagi keselamatan.',
            ),
            _itemStatus(
              warna: const Color(0xFF6B7280),
              judul: 'Tutup',
              keterangan:
                  'Curug ditutup sementara untuk perbaikan fasilitas, pemulihan pasca-bencana, atau karena sudah di luar jam operasional (misal: malam hari).',
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3A6132),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'Kembali',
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
    );
  }

  Widget _itemStatus({
    required Color warna,
    required String judul,
    required String keterangan,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: warna,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                judul,
                style: TextStyle(
                  color: warna,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            keterangan,
            style: const TextStyle(
              fontSize: 12.5,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
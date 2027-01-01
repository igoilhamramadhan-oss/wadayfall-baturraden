import 'package:flutter/material.dart';

class CurugGaleri {
  final int? id;
  final String? fotoUrl;

  const CurugGaleri({
    this.id,
    this.fotoUrl,
  });

  factory CurugGaleri.fromJson(Map<String, dynamic> obj) {
    return CurugGaleri(
      id: obj['id'] == null ? null : int.tryParse(obj['id'].toString()),
      fotoUrl: obj['foto_url']?.toString(),
    );
  }
}

class Curug {
  int? id;
  String? namaCurug;
  String? status;
  String? hargaTiket;
  String? gambar;
  String? lokasi;
  String? deskripsi;
  int? kuotaHarian;
  String? jamBuka;
  String? jamTutup;
  String? cuaca;
  String? pesanPeringatan;
  String? createdAt;

  String? tanggalKuota;
  int? sisaKuota;
  List<CurugGaleri> galeri;

  Curug({
    this.id,
    this.namaCurug,
    this.status,
    this.hargaTiket,
    this.gambar,
    this.lokasi,
    this.deskripsi,
    this.kuotaHarian,
    this.jamBuka,
    this.jamTutup,
    this.cuaca,
    this.pesanPeringatan,
    this.createdAt,
    this.tanggalKuota,
    this.sisaKuota,
    this.galeri = const [],
  });

  factory Curug.fromJson(Map<String, dynamic> obj) {
    final rawGaleri = obj['galeri'];
    final daftarGaleri = rawGaleri is List
        ? rawGaleri
            .whereType()
            .map((item) => CurugGaleri.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const <CurugGaleri>[];

    return Curug(
      id: obj['id'] == null ? null : int.tryParse(obj['id'].toString()),
      namaCurug: obj['nama_curug']?.toString(),
      status: (obj['status_keamanan'] ?? obj['status'])?.toString(),
      hargaTiket: obj['harga_tiket']?.toString(),
      gambar: (obj['foto_utama'] ?? obj['gambar'])?.toString(),
      lokasi: obj['lokasi']?.toString(),
      deskripsi: obj['deskripsi']?.toString(),
      kuotaHarian: obj['kuota_harian'] == null
          ? null
          : int.tryParse(obj['kuota_harian'].toString()),
      jamBuka: obj['jam_buka']?.toString(),
      jamTutup: obj['jam_tutup']?.toString(),
      cuaca: obj['cuaca']?.toString(),
      pesanPeringatan: obj['pesan_peringatan']?.toString(),
      createdAt: obj['created_at']?.toString(),
      tanggalKuota: obj['tanggal_kuota']?.toString(),
      sisaKuota: obj['sisa_kuota'] == null
          ? null
          : int.tryParse(obj['sisa_kuota'].toString()),
      galeri: daftarGaleri,
    );
  }

  // Konversi angka polos ("25000") ke int 25000 untuk perkalian
  int get hargaAngka {
    if (hargaTiket == null) return 0;
    return num.tryParse(hargaTiket!.trim())?.toInt() ?? 0;
  }

  // Tampilan siap pakai (contoh: "Rp25.000")
  String get hargaFormat => formatRupiah(hargaAngka);

  // Format jam operasional 
  String get jamOperasional {
    if (jamBuka == null || jamTutup == null) return '-';
    final buka = jamBuka!.length >= 5 ? jamBuka!.substring(0, 5) : jamBuka!;
    final tutup = jamTutup!.length >= 5 ? jamTutup!.substring(0, 5) : jamTutup!;
    return '$buka - $tutup WIB';
  }

  static String formatRupiah(int angka) {
    final str = angka.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final posisiDariBelakang = str.length - i;
      buffer.write(str[i]);
      if (posisiDariBelakang > 1 && posisiDariBelakang % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp$buffer';
  }

  Color get statusColor {
    switch (status?.toLowerCase()) {
      case 'aman':
        return const Color(0xFF10B981);
      case 'waspada':
        return const Color(0xFFF59E0B);
      case 'bahaya':
        return const Color(0xFFEF4444);
      case 'tutup':
      default:
        return const Color(0xFF6B7280);
    }
  }
}
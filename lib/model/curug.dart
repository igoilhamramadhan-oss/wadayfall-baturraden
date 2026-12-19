import 'package:flutter/material.dart';

class Curug {
  int? id;
  String? namaCurug;
  String? status;
  String? hargaTiket;
  String? gambar;

  Curug({
    this.id,
    this.namaCurug,
    this.status,
    this.hargaTiket,
    this.gambar,
  });

  factory Curug.fromJson(Map<String, dynamic> obj) {
    return Curug(
      id: obj['id'] == null ? null : int.tryParse(obj['id'].toString()),
      namaCurug: obj['nama_curug']?.toString(),
      status: obj['status']?.toString(),
      hargaTiket: obj['harga_tiket']?.toString(),
      gambar: obj['gambar']?.toString(),
    );
  }

  int get hargaAngka {
    if (hargaTiket == null) return 0;
    return num.tryParse(hargaTiket!.trim())?.toInt() ?? 0;
  }

  String get hargaFormat => formatRupiah(hargaAngka);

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

  // Penentuan warna indikator berdasarkan status curug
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
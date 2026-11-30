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
      id: obj['id'],
      namaCurug: obj['nama_curug'],
      status: obj['status'],
      hargaTiket: obj['harga_tiket'],
      gambar: obj['gambar'],
    );
  }

  // Penentuan warna indikator berdasarkan status curug
  Color get statusColor {
    switch (status) {
      case 'Aman':
        return const Color(0xFF10B981);
      case 'Waspada':
        return const Color(0xFFF59E0B);
      case 'Bahaya':
        return const Color(0xFFEF4444);
      case 'Tutup':
      default:
        return Color(0xFF6B7280);
    }
  }
}
import 'curug.dart';

class Pesanan {
  int? id;
  Curug curug;
  String tanggal; // YYYY-MM-DD dari API, atau teks tampilan
  int jumlahTiket;
  int? hargaTiketSatuan;
  int? subtotal;
  int biayaAdmin;
  int totalHarga;
  String metodePembayaran;
  String? refPembayaran;
  String? qrPembayaran;
  String statusPembayaran; // pending | paid | expired | refunded
  String? statusEscrow;
  String? statusTiket;
  String? kodeBooking;
  String? alasanRefund;
  String? expiredAt;
  String? paidAt;
  String? createdAt;
  String? peringatan;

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

  Pesanan({
    this.id,
    required this.curug,
    required this.tanggal,
    required this.jumlahTiket,
    this.hargaTiketSatuan,
    this.subtotal,
    this.biayaAdmin = 0,
    required this.totalHarga,
    required this.metodePembayaran,
    this.refPembayaran,
    this.qrPembayaran,
    this.statusPembayaran = 'pending',
    this.statusEscrow,
    this.statusTiket,
    this.kodeBooking,
    this.alasanRefund,
    this.expiredAt,
    this.paidAt,
    this.createdAt,
    this.peringatan,
  });

  factory Pesanan.fromJson(Map<String, dynamic> obj) {
    final curugObj = Curug(
      id: obj['curug_id'] == null
          ? null
          : int.tryParse(obj['curug_id'].toString()),
      namaCurug: obj['nama_curug']?.toString(),
      lokasi: obj['lokasi']?.toString(),
      gambar: obj['foto_utama']?.toString(),
      jamBuka: obj['jam_buka']?.toString(),
      jamTutup: obj['jam_tutup']?.toString(),
      status: obj['status_keamanan']?.toString(),
      cuaca: obj['cuaca']?.toString(),
      pesanPeringatan: obj['pesan_peringatan']?.toString(),
      hargaTiket: obj['harga_tiket_satuan']?.toString(),
    );

    return Pesanan(
      id: obj['id'] == null ? null : int.tryParse(obj['id'].toString()),
      curug: curugObj,
      tanggal: obj['tanggal_kunjungan']?.toString() ?? '',
      jumlahTiket: int.tryParse(obj['jumlah_tiket']?.toString() ?? '') ?? 0,
      hargaTiketSatuan: obj['harga_tiket_satuan'] == null
          ? null
          : int.tryParse(obj['harga_tiket_satuan'].toString()),
      subtotal: obj['subtotal'] == null
          ? null
          : int.tryParse(obj['subtotal'].toString()),
      biayaAdmin: int.tryParse(obj['biaya_admin']?.toString() ?? '') ?? 0,
      totalHarga: int.tryParse(obj['total_bayar']?.toString() ?? '') ?? 0,
      metodePembayaran: obj['metode_pembayaran']?.toString() ?? '',
      refPembayaran: obj['ref_pembayaran']?.toString(),
      qrPembayaran: obj['qr_pembayaran']?.toString(),
      statusPembayaran: obj['status_pembayaran']?.toString() ?? 'pending',
      statusEscrow: obj['status_escrow']?.toString(),
      statusTiket: obj['status_tiket']?.toString(),
      kodeBooking: obj['kode_booking']?.toString(),
      alasanRefund: obj['alasan_refund']?.toString(),
      expiredAt: obj['expired_at']?.toString(),
      paidAt: obj['paid_at']?.toString(),
      createdAt: obj['created_at']?.toString(),
      peringatan: obj['peringatan']?.toString(),
    );
  }

  String get totalFormat => Curug.formatRupiah(totalHarga);

  bool get isBerhasil {
    final s = statusPembayaran.toLowerCase();
    return s == 'paid' || s == 'berhasil';
  }

  bool get isPending {
    final s = statusPembayaran.toLowerCase();
    return s == 'pending' || s == 'menunggu pembayaran';
  }

  String get statusLabel {
    switch (statusPembayaran.toLowerCase()) {
      case 'paid':
      case 'berhasil':
        return 'Berhasil';
      case 'pending':
      case 'menunggu pembayaran':
        return 'Menunggu Pembayaran';
      case 'expired':
        return 'Kedaluwarsa / Batal';
      case 'refunded':
        return 'Refund';
      default:
        return statusPembayaran;
    }
  }

  // Mengubah "2026-12-29" menjadi "29 Desember 2026" untuk tampilan
  String get tanggalTampil {
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})').firstMatch(tanggal);
    if (match == null) return tanggal;
    final tahun = match.group(1)!;
    final bulan = int.tryParse(match.group(2)!) ?? 0;
    final hari = int.tryParse(match.group(3)!) ?? 0;
    if (bulan < 1 || bulan > 12) return tanggal;
    return '$hari ${_namaBulan[bulan - 1]} $tahun';
  }
}
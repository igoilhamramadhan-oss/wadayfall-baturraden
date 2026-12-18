import 'curug.dart';

class Pesanan {
  Curug curug;
  String tanggal;
  int jumlahTiket;
  int totalHarga;
  String metodePembayaran;
  String statusPembayaran;
  String? kodeBooking;

  Pesanan({
    required this.curug,
    required this.tanggal,
    required this.jumlahTiket,
    required this.totalHarga,
    required this.metodePembayaran,
    this.statusPembayaran = 'Menunggu Pembayaran',
    this.kodeBooking,
  });

  // Mengembalikan totalHarga dalam format Rupiah (contoh: "Rp50.000")
  String get totalFormat => Curug.formatRupiah(totalHarga);

  // Mengecek apakah transaksi sudah berhasil dibayar
  bool get isBerhasil => statusPembayaran.toLowerCase() == 'berhasil';
}
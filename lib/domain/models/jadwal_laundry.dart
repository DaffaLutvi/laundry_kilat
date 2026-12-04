/// Model Data Utama: Jadwal antar-jemput cucian pelanggan
/// Semua field final, dilengkapi dengan fromJson()
class JadwalLaundry {
  final String id;
  final String namaPelanggan;
  final String alamat;
  final String hari;
  final String jam;
  final String jenisLayanan; // 'Jemput', 'Antar', 'Ambil di Toko'

  const JadwalLaundry({
    required this.id,
    required this.namaPelanggan,
    required this.alamat,
    required this.hari,
    required this.jam,
    required this.jenisLayanan,
  });

  factory JadwalLaundry.fromJson(Map<String, dynamic> json) {
    return JadwalLaundry(
      id: json['id'] as String,
      namaPelanggan: json['namaPelanggan'] as String,
      alamat: json['alamat'] as String,
      hari: json['hari'] as String,
      jam: json['jam'] as String,
      jenisLayanan: json['jenisLayanan'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'namaPelanggan': namaPelanggan,
      'alamat': alamat,
      'hari': hari,
      'jam': jam,
      'jenisLayanan': jenisLayanan,
    };
  }
}

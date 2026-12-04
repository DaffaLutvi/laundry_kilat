/// Model Data Informasi: Informasi promo, paket, tips, estimasi pengerjaan
/// Semua field final, dilengkapi fromJson()
class InfoLaundry {
  final String id;
  final String judul;
  final String deskripsi;
  final String kategori; // 'Promo', 'Paket', 'Tips', 'Estimasi', 'Layanan'
  final bool isPenting;

  const InfoLaundry({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.kategori,
    this.isPenting = false,
  });

  factory InfoLaundry.fromJson(Map<String, dynamic> json) {
    return InfoLaundry(
      id: json['id'] as String,
      judul: json['judul'] as String,
      deskripsi: json['deskripsi'] as String,
      kategori: json['kategori'] as String,
      isPenting: json['isPenting'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'deskripsi': deskripsi,
      'kategori': kategori,
      'isPenting': isPenting,
    };
  }
}

/// Model Data Aksi: Order cucian yang perlu diproses (ada di checklist).
/// Semua field final, dilengkapi fromJson() dan copyWith()
class CucianOrder {
  final String id;
  final String namaPelanggan;
  final double beratKg;
  final String jenisLayanan; // 'Cuci Setrika', 'Cuci Kering', 'Setrika Saja'
  final bool isDone;

  const CucianOrder({
    required this.id,
    required this.namaPelanggan,
    required this.beratKg,
    required this.jenisLayanan,
    this.isDone = false,
  });

  factory CucianOrder.fromJson(Map<String, dynamic> json) {
    return CucianOrder(
      id: json['id'] as String,
      namaPelanggan: json['namaPelanggan'] as String,
      beratKg: (json['beratKg'] as num).toDouble(),
      jenisLayanan: json['jenisLayanan'] as String,
      isDone: json['isDone'] as bool? ?? false,
    );
  }

  CucianOrder copyWith({
    String? id,
    String? namaPelanggan,
    double? beratKg,
    String? jenisLayanan,
    bool? isDone,
  }) {
    return CucianOrder(
      id: id ?? this.id,
      namaPelanggan: namaPelanggan ?? this.namaPelanggan,
      beratKg: beratKg ?? this.beratKg,
      jenisLayanan: jenisLayanan ?? this.jenisLayanan,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'namaPelanggan': namaPelanggan,
      'beratKg': beratKg,
      'jenisLayanan': jenisLayanan,
      'isDone': isDone,
    };
  }
}

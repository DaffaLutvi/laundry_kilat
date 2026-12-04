import '../../domain/models/jadwal_laundry.dart';
import '../../domain/models/cucian_order.dart';
import '../../domain/models/info_laundry.dart';

/// Service: Menyediakan data contoh memakai Future.delayed() sebagai simulasi server.
/// Minimal 5 data untuk setiap jenis.
class LaundryKilatService {
  /// Simulasi fetch jadwal dari server (delay 600ms)
  Future<List<JadwalLaundry>> fetchJadwal() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return [
      JadwalLaundry.fromJson({
        'id': 'JDW-001',
        'namaPelanggan': 'Ibu Siti Rahma',
        'alamat': 'Jl. Melati No. 12, RT 02/05',
        'hari': 'Senin',
        'jam': '08:00',
        'jenisLayanan': 'Jemput',
      }),
      JadwalLaundry.fromJson({
        'id': 'JDW-002',
        'namaPelanggan': 'Bapak Bambang',
        'alamat': 'Perum Griya Asri Blok B4',
        'hari': 'Senin',
        'jam': '09:30',
        'jenisLayanan': 'Antar',
      }),
      JadwalLaundry.fromJson({
        'id': 'JDW-003',
        'namaPelanggan': 'Ibu Dewi Lestari',
        'alamat': 'Jl. Mawar Indah No. 5',
        'hari': 'Selasa',
        'jam': '11:00',
        'jenisLayanan': 'Ambil di Toko',
      }),
      JadwalLaundry.fromJson({
        'id': 'JDW-004',
        'namaPelanggan': 'Mas Dimas Pratama',
        'alamat': 'Kost Podomoro Kamar 10',
        'hari': 'Selasa',
        'jam': '14:15',
        'jenisLayanan': 'Jemput',
      }),
      JadwalLaundry.fromJson({
        'id': 'JDW-005',
        'namaPelanggan': 'Mbak Rina Susanti',
        'alamat': 'Apartemen Sentral Tower A Lt. 7',
        'hari': 'Rabu',
        'jam': '16:30',
        'jenisLayanan': 'Antar',
      }),
      JadwalLaundry.fromJson({
        'id': 'JDW-006',
        'namaPelanggan': 'Bapak Hendra Wijaya',
        'alamat': 'Jl. Kenanga No. 88',
        'hari': 'Rabu',
        'jam': '09:00',
        'jenisLayanan': 'Jemput',
      }),
      JadwalLaundry.fromJson({
        'id': 'JDW-007',
        'namaPelanggan': 'Ibu Maya Santoso',
        'alamat': 'Jl. Cempaka No. 15',
        'hari': 'Kamis',
        'jam': '10:00',
        'jenisLayanan': 'Antar',
      }),
    ];
  }

  /// Simulasi fetch order cucian dari server (delay 700ms)
  Future<List<CucianOrder>> fetchCucianOrders() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return [
      CucianOrder.fromJson({
        'id': 'CCN-001',
        'namaPelanggan': 'Budi Santoso',
        'beratKg': 4.5,
        'jenisLayanan': 'Cuci Setrika',
        'isDone': false,
      }),
      CucianOrder.fromJson({
        'id': 'CCN-002',
        'namaPelanggan': 'Ibu Ani Suryani',
        'beratKg': 3.0,
        'jenisLayanan': 'Cuci Kering',
        'isDone': false,
      }),
      CucianOrder.fromJson({
        'id': 'CCN-003',
        'namaPelanggan': 'Pak Joko Widodo',
        'beratKg': 7.0,
        'jenisLayanan': 'Cuci Setrika',
        'isDone': false,
      }),
      CucianOrder.fromJson({
        'id': 'CCN-004',
        'namaPelanggan': 'Mbak Citra Ayu',
        'beratKg': 2.0,
        'jenisLayanan': 'Setrika Saja',
        'isDone': false,
      }),
      CucianOrder.fromJson({
        'id': 'CCN-005',
        'namaPelanggan': 'Kak Aldi Firmansyah',
        'beratKg': 5.5,
        'jenisLayanan': 'Cuci Kering',
        'isDone': false,
      }),
      CucianOrder.fromJson({
        'id': 'CCN-006',
        'namaPelanggan': 'Ibu Ratna Dewi',
        'beratKg': 6.0,
        'jenisLayanan': 'Cuci Setrika',
        'isDone': true,
      }),
      CucianOrder.fromJson({
        'id': 'CCN-007',
        'namaPelanggan': 'Mas Gilang Ramadhan',
        'beratKg': 3.5,
        'jenisLayanan': 'Setrika Saja',
        'isDone': true,
      }),
      CucianOrder.fromJson({
        'id': 'CCN-008',
        'namaPelanggan': 'Bapak Agus Pramono',
        'beratKg': 4.0,
        'jenisLayanan': 'Cuci Kering',
        'isDone': true,
      }),
    ];
  }

  /// Simulasi fetch informasi/promo dari server (delay 500ms)
  Future<List<InfoLaundry>> fetchInfoLaundry() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      InfoLaundry.fromJson({
        'id': 'INF-001',
        'judul': 'Diskon 20% Pelanggan Baru',
        'deskripsi':
            'Potongan 20% untuk cuci pertama minimal 5 kg. Masukkan kupon: BARUKILAT.',
        'kategori': 'Promo',
        'isPenting': true,
      }),
      InfoLaundry.fromJson({
        'id': 'INF-002',
        'judul': 'Paket Langganan Hemat Bulanan',
        'deskripsi':
            'Paket 30 kg seharga Rp 180.000 (hemat Rp 30.000). Gratis antar-jemput 4 kali.',
        'kategori': 'Paket',
        'isPenting': true,
      }),
      InfoLaundry.fromJson({
        'id': 'INF-003',
        'judul': 'Layanan Kilat Super Cepat (3 Jam)',
        'deskripsi':
            'Cucian selesai dalam 3 jam! Bersih, harum tahan lama, dan langsung siap pakai.',
        'kategori': 'Layanan',
        'isPenting': false,
      }),
      InfoLaundry.fromJson({
        'id': 'INF-004',
        'judul': 'Estimasi Pengerjaan Standar',
        'deskripsi':
            'Cuci Setrika 24 jam. Cuci Kering 12 jam. Setrika Saja 8 jam.',
        'kategori': 'Estimasi',
        'isPenting': false,
      }),
      InfoLaundry.fromJson({
        'id': 'INF-005',
        'judul': 'Tips Merawat Serat Pakaian',
        'deskripsi':
            'Pisahkan cucian luntur dan bahan rajut/katun agar pakaian tetap terjaga awet.',
        'kategori': 'Tips',
        'isPenting': false,
      }),
      InfoLaundry.fromJson({
        'id': 'INF-006',
        'judul': 'Promo Akhir Pekan Ceria',
        'deskripsi':
            'Diskon 10% setiap hari Sabtu dan Minggu untuk semua paket Cuci Setrika.',
        'kategori': 'Promo',
        'isPenting': true,
      }),
    ];
  }
}

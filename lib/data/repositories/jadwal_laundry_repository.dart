import 'package:flutter/foundation.dart';
import '../../domain/models/jadwal_laundry.dart';
import '../services/laundry_kilat_service.dart';

/// Repository untuk data jadwal antar-jemput cucian
class JadwalLaundryRepository extends ChangeNotifier {
  final LaundryKilatService _service;
  List<JadwalLaundry> _jadwalList = [];

  JadwalLaundryRepository(this._service);

  List<JadwalLaundry> get allJadwal => List.unmodifiable(_jadwalList);

  /// Load jadwal dari service
  Future<void> loadJadwal() async {
    _jadwalList = await _service.fetchJadwal();
    notifyListeners();
  }

  /// Filter jadwal berdasarkan hari
  List<JadwalLaundry> getJadwalByHari(String hari) {
    if (hari == 'Semua') return allJadwal;
    return _jadwalList.where((j) => j.hari == hari).toList();
  }

  /// Jadwal untuk hari ini (Senin sebagai default)
  List<JadwalLaundry> get jadwalHariIni {
    final hariIni = _getHariIni();
    return getJadwalByHari(hariIni);
  }

  String _getHariIni() {
    final now = DateTime.now();
    const daftarHari = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu'
    ];
    return daftarHari[now.weekday - 1];
  }

  /// Tambah jadwal baru (CRUD)
  void addJadwal(JadwalLaundry jadwal) {
    _jadwalList.add(jadwal);
    notifyListeners();
  }

  /// Update jadwal yang ada (CRUD)
  void updateJadwal(JadwalLaundry updatedJadwal) {
    final index = _jadwalList.indexWhere((j) => j.id == updatedJadwal.id);
    if (index != -1) {
      _jadwalList[index] = updatedJadwal;
      notifyListeners();
    }
  }

  /// Hapus jadwal (CRUD)
  void deleteJadwal(String id) {
    _jadwalList.removeWhere((j) => j.id == id);
    notifyListeners();
  }
}

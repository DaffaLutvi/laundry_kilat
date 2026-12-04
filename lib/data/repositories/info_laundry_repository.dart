import 'package:flutter/foundation.dart';
import '../../domain/models/info_laundry.dart';
import '../services/laundry_kilat_service.dart';

/// Repository untuk data informasi laundry (promo, paket, tips, estimasi)
class InfoLaundryRepository extends ChangeNotifier {
  final LaundryKilatService _service;
  List<InfoLaundry> _infoList = [];

  InfoLaundryRepository(this._service);

  List<InfoLaundry> get allInfo => List.unmodifiable(_infoList);

  /// Load info dari service
  Future<void> loadInfo() async {
    _infoList = await _service.fetchInfoLaundry();
    notifyListeners();
  }

  /// Filter berdasarkan kategori
  List<InfoLaundry> getInfoByKategori(String kategori) {
    if (kategori == 'Semua') return allInfo;
    return _infoList.where((i) => i.kategori == kategori).toList();
  }

  /// Hanya info yang penting
  List<InfoLaundry> get infoPenting {
    return _infoList.where((i) => i.isPenting).toList();
  }

  /// Daftar kategori yang tersedia
  List<String> get daftarKategori {
    final set = <String>{'Semua'};
    for (final item in _infoList) {
      set.add(item.kategori);
    }
    return set.toList();
  }

  /// Tambah info baru (CRUD)
  void addInfo(InfoLaundry info) {
    _infoList.add(info);
    // Sortir: penting di atas
    _sortByPenting();
    notifyListeners();
  }

  /// Hapus info (CRUD)
  void deleteInfo(String id) {
    _infoList.removeWhere((i) => i.id == id);
    notifyListeners();
  }

  /// Toggle status penting (CRUD)
  void togglePenting(String id) {
    final index = _infoList.indexWhere((i) => i.id == id);
    if (index != -1) {
      final current = _infoList[index];
      _infoList[index] = InfoLaundry(
        id: current.id,
        judul: current.judul,
        deskripsi: current.deskripsi,
        kategori: current.kategori,
        isPenting: !current.isPenting,
      );
      _sortByPenting();
      notifyListeners();
    }
  }

  void _sortByPenting() {
    _infoList.sort((a, b) {
      if (a.isPenting && !b.isPenting) return -1;
      if (!a.isPenting && b.isPenting) return 1;
      return 0;
    });
  }
}

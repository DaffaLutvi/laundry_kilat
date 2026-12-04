import 'package:flutter/foundation.dart';
import '../../domain/models/cucian_order.dart';
import '../services/laundry_kilat_service.dart';

/// Repository untuk data order cucian (data aksi) - ChangeNotifier agar badge tab berubah
class CucianOrderRepository extends ChangeNotifier {
  final LaundryKilatService _service;
  List<CucianOrder> _cucianList = [];

  CucianOrderRepository(this._service);

  List<CucianOrder> get allCucian => List.unmodifiable(_cucianList);

  /// Load cucian dari service
  Future<void> loadCucian() async {
    _cucianList = await _service.fetchCucianOrders();
    notifyListeners();
  }

  /// Cucian yang belum selesai (untuk Beranda & Checklist)
  List<CucianOrder> get cucianAktif {
    return _cucianList.where((c) => !c.isDone).toList();
  }

  /// Cucian yang sudah selesai
  List<CucianOrder> get cucianSelesai {
    return _cucianList.where((c) => c.isDone).toList();
  }

  /// Toggle status cucian (checklist)
  void toggleStatus(String id) {
    final index = _cucianList.indexWhere((c) => c.id == id);
    if (index != -1) {
      final current = _cucianList[index];
      _cucianList[index] = current.copyWith(isDone: !current.isDone);
      notifyListeners();
    }
  }

  /// Jumlah belum selesai (untuk badge)
  int get aktifCount => cucianAktif.length;

  /// Jumlah selesai
  int get selesaiCount => cucianSelesai.length;

  /// Tambah cucian baru (CRUD)
  void addCucian(CucianOrder order) {
    _cucianList.add(order);
    notifyListeners();
  }

  /// Hapus cucian (CRUD)
  void deleteCucian(String id) {
    _cucianList.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}

import 'package:flutter/foundation.dart';
import '../../data/repositories/jadwal_laundry_repository.dart';
import '../../data/repositories/cucian_order_repository.dart';
import '../../domain/models/jadwal_laundry.dart';
import '../../domain/models/cucian_order.dart';

/// ViewModel untuk halaman Beranda.
/// Menggabungkan data dari JadwalLaundryRepository dan CucianOrderRepository.
class HomeViewModel extends ChangeNotifier {
  final JadwalLaundryRepository _jadwalRepo;
  final CucianOrderRepository _cucianRepo;

  bool _isLoading = false;
  String? _error;

  HomeViewModel({
    required JadwalLaundryRepository jadwalRepo,
    required CucianOrderRepository cucianRepo,
  })  : _jadwalRepo = jadwalRepo,
        _cucianRepo = cucianRepo {
    // Dengarkan perubahan repository agar Beranda ikut refresh
    // saat CRUD dilakukan dari halaman lain (Jadwal/Checklist).
    _jadwalRepo.addListener(_onRepoChanged);
    _cucianRepo.addListener(_onRepoChanged);
  }

  void _onRepoChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    _jadwalRepo.removeListener(_onRepoChanged);
    _cucianRepo.removeListener(_onRepoChanged);
    super.dispose();
  }

  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Jadwal hari ini dari repository jadwal
  List<JadwalLaundry> get jadwalHariIni => _jadwalRepo.jadwalHariIni;

  /// Order cucian yang belum selesai dari repository cucian
  List<CucianOrder> get cucianAktif => _cucianRepo.cucianAktif;

  // --- Statistik Ringkasan (migrasi fitur Beranda lama) ---

  /// Total semua order cucian
  int get totalOrder => _cucianRepo.allCucian.length;

  /// Order yang sudah selesai
  int get selesaiOrder => _cucianRepo.selesaiCount;

  /// Order yang masih aktif (belum selesai)
  int get aktifOrder => _cucianRepo.aktifCount;

  /// Teks ringkasan selesai, mis. "3 dari 8 selesai"
  String get ringkasanSelesai => '$selesaiOrder dari $totalOrder selesai';

  /// Persentase keselesaian (0.0 - 1.0)
  double get persentaseSelesai =>
      totalOrder == 0 ? 0.0 : selesaiOrder / totalOrder;

  /// Toggle status selesai cucian langsung dari Beranda
  void toggleSelesaiCucian(String id) {
    _cucianRepo.toggleStatus(id);
    notifyListeners();
  }

  /// Load data dari kedua repository secara bersamaan
  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await Future.wait([
        _jadwalRepo.loadJadwal(),
        _cucianRepo.loadCucian(),
      ]);
    } catch (e) {
      _error = 'Gagal memuat data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

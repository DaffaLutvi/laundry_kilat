import 'package:flutter/foundation.dart';
import '../../data/repositories/jadwal_laundry_repository.dart';
import '../../domain/models/jadwal_laundry.dart';

/// ViewModel untuk halaman Jadwal (daftar per hari dengan SegmentedButton)
class JadwalViewModel extends ChangeNotifier {
  final JadwalLaundryRepository _repository;

  bool _isLoading = false;
  String? _error;
  String _selectedHari = 'Semua';

  JadwalViewModel({required JadwalLaundryRepository repository})
      : _repository = repository {
    _repository.addListener(_onRepoChanged);
  }

  void _onRepoChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    _repository.removeListener(_onRepoChanged);
    super.dispose();
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedHari => _selectedHari;

  List<JadwalLaundry> get jadwalList {
    return _repository.getJadwalByHari(_selectedHari);
  }

  List<String> get daftarHari => [
        'Semua',
        'Senin',
        'Selasa',
        'Rabu',
        'Kamis',
        'Jumat',
        'Sabtu',
        'Minggu'
      ];

  void setSelectedHari(String hari) {
    _selectedHari = hari;
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _repository.loadJadwal();
    } catch (e) {
      _error = 'Gagal memuat jadwal: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Tambah jadwal baru (CRUD)
  void addJadwal(JadwalLaundry jadwal) {
    _repository.addJadwal(jadwal);
    notifyListeners();
  }

  /// Update jadwal yang sudah ada (CRUD)
  void updateJadwal(JadwalLaundry jadwal) {
    _repository.updateJadwal(jadwal);
    notifyListeners();
  }

  /// Hapus jadwal (CRUD)
  void deleteJadwal(String id) {
    _repository.deleteJadwal(id);
    notifyListeners();
  }
}

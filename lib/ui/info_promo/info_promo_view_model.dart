import 'package:flutter/foundation.dart';
import '../../data/repositories/info_laundry_repository.dart';
import '../../domain/models/info_laundry.dart';

/// ViewModel untuk halaman Info & Promo (fitur buatan sendiri)
class InfoPromoViewModel extends ChangeNotifier {
  final InfoLaundryRepository _repository;

  bool _isLoading = false;
  String? _error;
  String _selectedKategori = 'Semua';

  InfoPromoViewModel({required InfoLaundryRepository repository})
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
  String get selectedKategori => _selectedKategori;

  List<InfoLaundry> get infoList {
    return _repository.getInfoByKategori(_selectedKategori);
  }

  List<String> get daftarKategori => _repository.daftarKategori;

  void setSelectedKategori(String kategori) {
    _selectedKategori = kategori;
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _repository.loadInfo();
    } catch (e) {
      _error = 'Gagal memuat info: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Tambah info baru (CRUD)
  void addInfo(InfoLaundry info) {
    _repository.addInfo(info);
    notifyListeners();
  }

  /// Hapus info (CRUD)
  void deleteInfo(String id) {
    _repository.deleteInfo(id);
    notifyListeners();
  }

  /// Toggle status penting (CRUD)
  void togglePenting(String id) {
    _repository.togglePenting(id);
    notifyListeners();
  }

  /// Buat pesan untuk dibagikan ke pelanggan
  String buatPesanBagikan(InfoLaundry info) {
    final buffer = StringBuffer();
    buffer.writeln('📢 *Info ${info.kategori} - Laundry Kilat*');
    buffer.writeln();
    buffer.writeln('*${info.judul}*');
    buffer.writeln();
    buffer.writeln(info.deskripsi);
    buffer.writeln();
    if (info.isPenting) {
      buffer.writeln('⚠️ *PENTING: Jangan lewatkan info ini!*');
      buffer.writeln();
    }
    buffer.writeln('---');
    buffer.writeln('Hubungi kami untuk info lebih lanjut!');
    buffer.writeln('Laundry Kilat - Cepat, Bersih, Terpercaya! 🧺✨');
    return buffer.toString();
  }
}

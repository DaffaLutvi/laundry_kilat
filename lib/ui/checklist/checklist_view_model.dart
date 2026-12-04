import 'package:flutter/foundation.dart';
import '../../data/repositories/cucian_order_repository.dart';
import '../../domain/models/cucian_order.dart';

/// ViewModel untuk halaman Checklist order cucian
class ChecklistViewModel extends ChangeNotifier {
  final CucianOrderRepository _repository;

  bool _isLoading = false;
  String? _error;

  // Pengaturan lama pengerjaan per jenis layanan (jam per kg)
  double _jamCuciSetrika = 24.0;
  double _jamCuciKering = 12.0;
  double _jamSetrikaSaja = 6.0;
  double _jamKilat = 3.0;

  ChecklistViewModel({required CucianOrderRepository repository})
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
  double get jamCuciSetrika => _jamCuciSetrika;
  double get jamCuciKering => _jamCuciKering;
  double get jamSetrikaSaja => _jamSetrikaSaja;
  double get jamKilat => _jamKilat;

  List<CucianOrder> get cucianAktif => _repository.cucianAktif;
  List<CucianOrder> get cucianSelesai => _repository.cucianSelesai;

  /// Toggle status done pada sebuah order
  void toggleStatus(String id) {
    _repository.toggleStatus(id);
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _repository.loadCucian();
    } catch (e) {
      _error = 'Gagal memuat checklist: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Tambah cucian baru (CRUD)
  void addCucian(CucianOrder order) {
    _repository.addCucian(order);
    notifyListeners();
  }

  /// Hapus cucian (CRUD)
  void deleteCucian(String id) {
    _repository.deleteCucian(id);
    notifyListeners();
  }

  /// Hitung estimasi jam berdasarkan jenis layanan dan berat
  double hitungEstimasiJam(String jenisLayanan, double beratKg) {
    if (beratKg <= 0) return 0.0;
    switch (jenisLayanan) {
      case 'Cuci Setrika':
        return _jamCuciSetrika;
      case 'Cuci Kering':
        return _jamCuciKering;
      case 'Setrika Saja':
        return _jamSetrikaSaja;
      default:
        return _jamCuciSetrika;
    }
  }

  /// Hitung target waktu selesai dari sekarang
  DateTime hitungTargetSelesai(String jenisLayanan, double beratKg) {
    final jam = hitungEstimasiJam(jenisLayanan, beratKg);
    return DateTime.now().add(Duration(minutes: (jam * 60).round()));
  }

  /// Update pengaturan lama pengerjaan
  void updatePengaturanLamaPengerjaan({
    required double cuciSetrika,
    required double cuciKering,
    required double setrikaSaja,
    required double kilat,
  }) {
    _jamCuciSetrika = cuciSetrika;
    _jamCuciKering = cuciKering;
    _jamSetrikaSaja = setrikaSaja;
    _jamKilat = kilat;
    notifyListeners();
  }

  /// Buat pesan untuk dibagikan ke pelanggan
  String buatPesanBagikan(CucianOrder order) {
    final target = hitungTargetSelesai(order.jenisLayanan, order.beratKg);
    final jam = hitungEstimasiJam(order.jenisLayanan, order.beratKg);
    final buffer = StringBuffer();
    buffer.writeln('🧺 *Order Cucian - Laundry Kilat*');
    buffer.writeln();
    buffer.writeln('Nama: ${order.namaPelanggan}');
    buffer.writeln('Berat: ${order.beratKg.toStringAsFixed(1)} kg');
    buffer.writeln('Jenis: ${order.jenisLayanan}');
    buffer.writeln();
    buffer.writeln('⏱️ *Estimasi Selesai:*');
    buffer.writeln('~${jam.toStringAsFixed(0)} jam');
    buffer.writeln('Target: ${_formatTanggalWaktu(target)}');
    buffer.writeln();
    buffer.writeln('---');
    buffer.writeln('Terima kasih telah mempercayai Laundry Kilat!');
    buffer.writeln('Cepat, Bersih, Terpercaya! ✨');
    return buffer.toString();
  }

  String _formatTanggalWaktu(DateTime dt) {
    const daftarBulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    final bulan = daftarBulan[dt.month - 1];
    final jam = dt.hour.toString().padLeft(2, '0');
    final menit = dt.minute.toString().padLeft(2, '0');
    return '${dt.day} $bulan ${dt.year}, $jam:$menit WIB';
  }
}

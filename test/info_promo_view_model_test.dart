import 'package:flutter_test/flutter_test.dart';
import 'package:laundry_cepat/data/services/laundry_kilat_service.dart';
import 'package:laundry_cepat/data/repositories/info_laundry_repository.dart';
import 'package:laundry_cepat/ui/info_promo/info_promo_view_model.dart';

void main() {
  group('InfoPromoViewModel', () {
    late LaundryKilatService service;
    late InfoLaundryRepository repository;
    late InfoPromoViewModel viewModel;

    setUp(() {
      service = LaundryKilatService();
      repository = InfoLaundryRepository(service);
      viewModel = InfoPromoViewModel(repository: repository);
    });

    test('Initial state should be not loading and no error', () {
      expect(viewModel.isLoading, false);
      expect(viewModel.error, null);
      expect(viewModel.selectedKategori, 'Semua');
    });

    test('Load should set isLoading to true then false', () async {
      expect(viewModel.isLoading, false);
      
      final future = viewModel.load();
      
      // Immediately after calling load, isLoading should be true
      expect(viewModel.isLoading, true);
      
      await future;
      
      expect(viewModel.isLoading, false);
      expect(viewModel.error, null);
    });

    test('Load should populate info list from repository', () async {
      await viewModel.load();
      
      expect(viewModel.infoList.isNotEmpty, true);
      expect(viewModel.infoList.length, greaterThanOrEqualTo(5));
    });

    test('setSelectedKategori should update selected kategori', () async {
      await viewModel.load();
      
      viewModel.setSelectedKategori('Promo');
      expect(viewModel.selectedKategori, 'Promo');
      
      // Filter should work
      final promoList = viewModel.infoList;
      expect(promoList.every((info) => info.kategori == 'Promo'), true);
    });

    test('daftarKategori should include "Semua" and other categories', () async {
      await viewModel.load();
      
      final categories = viewModel.daftarKategori;
      expect(categories.contains('Semua'), true);
      expect(categories.length, greaterThan(1));
    });

    test('Selecting "Semua" should return all info', () async {
      await viewModel.load();
      
      viewModel.setSelectedKategori('Semua');
      final allCount = viewModel.infoList.length;
      
      expect(allCount, greaterThanOrEqualTo(5));
    });

    test('ViewModel should notify listeners on load', () async {
      var notified = false;
      viewModel.addListener(() {
        notified = true;
      });
      
      await viewModel.load();
      
      expect(notified, true);
    });

    test('ViewModel should notify listeners on kategori change', () {
      var notifyCount = 0;
      viewModel.addListener(() {
        notifyCount++;
      });
      
      viewModel.setSelectedKategori('Promo');
      
      expect(notifyCount, 1);
    });
  });
}

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

// NEW architecture (layered domain/data/ui structure)
import '../data/services/laundry_kilat_service.dart';
import '../data/repositories/jadwal_laundry_repository.dart';
import '../data/repositories/cucian_order_repository.dart';
import '../data/repositories/info_laundry_repository.dart';
import '../ui/home/home_view_model.dart';
import '../ui/jadwal/jadwal_view_model.dart';
import '../ui/checklist/checklist_view_model.dart';
import '../ui/info_promo/info_promo_view_model.dart';

/// Daftarkan semua Service, Repository, dan ViewModel di MultiProvider.
/// Gunakan context.read<T>() untuk mengambil di lapisan View.
Widget buildDependencies({required Widget child}) {
  return MultiProvider(
    providers: [
      // ── Lapisan Service ─────────────────────────────────────────
      Provider<LaundryKilatService>(
        create: (_) => LaundryKilatService(),
      ),

      // ── Lapisan Repository ───────────────────────────────────────
      ChangeNotifierProxyProvider<LaundryKilatService, JadwalLaundryRepository>(
        create: (ctx) => JadwalLaundryRepository(ctx.read<LaundryKilatService>()),
        update: (ctx, service, prev) =>
            prev ?? JadwalLaundryRepository(service),
      ),
      // CucianOrderRepository adalah ChangeNotifier agar Beranda & badge Checklist
      // ikut berubah saat item dicentang
      ChangeNotifierProxyProvider<LaundryKilatService, CucianOrderRepository>(
        create: (ctx) => CucianOrderRepository(ctx.read<LaundryKilatService>()),
        update: (ctx, service, prev) =>
            prev ?? CucianOrderRepository(service),
      ),
      ChangeNotifierProxyProvider<LaundryKilatService, InfoLaundryRepository>(
        create: (ctx) => InfoLaundryRepository(ctx.read<LaundryKilatService>()),
        update: (ctx, service, prev) =>
            prev ?? InfoLaundryRepository(service),
      ),

      // ── Lapisan ViewModel ─────────────────────────────────────────
      ChangeNotifierProxyProvider2<JadwalLaundryRepository,
          CucianOrderRepository, HomeViewModel>(
        create: (ctx) => HomeViewModel(
          jadwalRepo: ctx.read<JadwalLaundryRepository>(),
          cucianRepo: ctx.read<CucianOrderRepository>(),
        ),
        update: (ctx, jadwal, cucian, prev) =>
            prev ??
            HomeViewModel(
              jadwalRepo: jadwal,
              cucianRepo: cucian,
            ),
      ),
      ChangeNotifierProxyProvider<JadwalLaundryRepository, JadwalViewModel>(
        create: (ctx) => JadwalViewModel(
          repository: ctx.read<JadwalLaundryRepository>(),
        ),
        update: (ctx, repo, prev) => prev ?? JadwalViewModel(repository: repo),
      ),
      ChangeNotifierProxyProvider<CucianOrderRepository, ChecklistViewModel>(
        create: (ctx) => ChecklistViewModel(
          repository: ctx.read<CucianOrderRepository>(),
        ),
        update: (ctx, repo, prev) =>
            prev ?? ChecklistViewModel(repository: repo),
      ),
      ChangeNotifierProxyProvider<InfoLaundryRepository, InfoPromoViewModel>(
        create: (ctx) => InfoPromoViewModel(
          repository: ctx.read<InfoLaundryRepository>(),
        ),
        update: (ctx, repo, prev) =>
            prev ?? InfoPromoViewModel(repository: repo),
      ),
    ],
    child: child,
  );
}

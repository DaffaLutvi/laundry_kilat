import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'checklist_view_model.dart';
import '../../domain/models/cucian_order.dart';
import '../core/app_theme.dart';
import '../core/empty_state_widget.dart';
import '../core/cucian_form_sheet.dart';
import '../core/cucian_tile.dart';
import '../core/pengaturan_estimasi_dialog.dart';

/// Halaman Checklist: CheckboxListTile untuk data aksi
class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChecklistViewModel>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checklist Cucian'),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune_rounded),
            tooltip: 'Atur Lama Pengerjaan',
            onPressed: () => _showPengaturanEstimasiDialog(context),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddCucianSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Catat Cucian'),
      ),
      body: ListenableBuilder(
        listenable: context.read<ChecklistViewModel>(),
        builder: (context, child) {
          final vm = context.read<ChecklistViewModel>();

          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline, size: 48, color: colorScheme.error),
                    const SizedBox(height: 12),
                    Text(vm.error!, style: TextStyle(color: colorScheme.error)),
                    const SizedBox(height: 16),
                    FilledButton(onPressed: vm.load, child: const Text('Coba Lagi')),
                  ],
                ),
              ),
            );
          }

          final aktif = vm.cucianAktif;
          final selesai = vm.cucianSelesai;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            children: [
              // Bagian Aktif
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.pending_actions_rounded, size: 18, color: Colors.orange.shade800),
                  ),
                  const SizedBox(width: 8),
                  Text('Cucian Aktif (Proses)', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('${aktif.length}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.orange.shade900)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (aktif.isEmpty)
                const EmptyStateWidget(
                  icon: Icons.local_laundry_service_outlined,
                  title: 'Belum ada cucian aktif',
                  subtitle: 'Cucian yang perlu diproses akan muncul di sini.',
                )
              else
                ...aktif.map((order) => CucianTile(
                      order: order,
                      onToggle: (_) => vm.toggleStatus(order.id),
                      onShare: () =>
                          _bagikanPesan(context, vm.buatPesanBagikan(order)),
                      onDelete: () =>
                          _showDeleteCucianDialog(context, vm, order),
                    )),

              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),

              // Bagian Selesai
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppTheme.successGreenBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.check_circle_outline_rounded, size: 18, color: AppTheme.successGreen),
                  ),
                  const SizedBox(width: 8),
                  Text('Selesai', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.successGreen.withAlpha(25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('${selesai.length}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.successGreen)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (selesai.isEmpty)
                const EmptyStateWidget(
                  icon: Icons.check_circle_outline_rounded,
                  title: 'Belum ada cucian selesai',
                  subtitle: 'Cucian yang sudah ditandai selesai akan muncul di sini.',
                  iconColor: AppTheme.successGreen,
                )
              else
                ...selesai.map((order) => CucianTile(
                      order: order,
                      onToggle: (_) => vm.toggleStatus(order.id),
                      onShare: () =>
                          _bagikanPesan(context, vm.buatPesanBagikan(order)),
                      onDelete: () =>
                          _showDeleteCucianDialog(context, vm, order),
                    )),
            ],
          );
        },
      ),
    );
  }

  void _showAddCucianSheet(BuildContext context) {
    final vm = context.read<ChecklistViewModel>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => CucianFormSheet(
        onHitungEstimasiJam: (jenisLayanan, beratKg) =>
            vm.hitungEstimasiJam(jenisLayanan, beratKg),
        onSave: (order, shareLangsung) {
          vm.addCucian(order);
          if (shareLangsung) {
            _bagikanPesan(context, vm.buatPesanBagikan(order));
          }
        },
      ),
    );
  }

  void _showPengaturanEstimasiDialog(BuildContext context) {
    final vm = context.read<ChecklistViewModel>();
    showDialog(
      context: context,
      builder: (context) => PengaturanEstimasiDialog(
        initialCuciSetrika: vm.jamCuciSetrika,
        initialCuciKering: vm.jamCuciKering,
        initialSetrikaSaja: vm.jamSetrikaSaja,
        initialKilat: vm.jamKilat,
        onSave: ({
          required double cuciSetrika,
          required double cuciKering,
          required double setrikaSaja,
          required double kilat,
        }) =>
            vm.updatePengaturanLamaPengerjaan(
          cuciSetrika: cuciSetrika,
          cuciKering: cuciKering,
          setrikaSaja: setrikaSaja,
          kilat: kilat,
        ),
      ),
    );
  }

  void _showDeleteCucianDialog(BuildContext context, ChecklistViewModel vm, CucianOrder order) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Order?'),
        content: Text(
            'Yakin ingin menghapus order cucian milik "${order.namaPelanggan}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              vm.deleteCucian(order.id);
              Navigator.of(dialogContext).pop();
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _bagikanPesan(BuildContext context, String pesan) {
    // Salin ke clipboard sebagai mekanisme berbagi tanpa dependensi eksternal
    Clipboard.setData(ClipboardData(text: pesan));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Pesan estimasi disalin ke clipboard'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.primaryColor,
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }
}


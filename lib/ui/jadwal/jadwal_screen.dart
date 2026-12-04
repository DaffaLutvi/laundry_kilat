import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'jadwal_view_model.dart';
import '../../domain/models/jadwal_laundry.dart';
import '../core/app_theme.dart';
import '../core/empty_state_widget.dart';
import '../core/jadwal_form_sheet.dart';
import '../core/jadwal_card.dart';

/// Halaman Jadwal: SegmentedButton filter hari, daftar jadwal dengan card bergaya
class JadwalScreen extends StatefulWidget {
  const JadwalScreen({super.key});

  @override
  State<JadwalScreen> createState() => _JadwalScreenState();
}

class _JadwalScreenState extends State<JadwalScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<JadwalViewModel>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Antar-Jemput'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddJadwalSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Tambah Jadwal'),
      ),
      body: ListenableBuilder(
        listenable: context.read<JadwalViewModel>(),
        builder: (context, child) {
          final vm = context.read<JadwalViewModel>();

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

          // Hanya tampilkan 3 hari unggulan + "Semua" di SegmentedButton
          // lalu sisanya lewat FilterChip
          final hariSegmen = ['Semua', 'Senin', 'Selasa', 'Rabu'];
          final hariChip = ['Kamis', 'Jumat', 'Sabtu', 'Minggu'];

          return Column(
            children: [
              const SizedBox(height: 8),

              // SegmentedButton untuk 3+ segmen (FR requirement: minimal 3)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SegmentedButton<String>(
                  segments: hariSegmen
                      .map((h) => ButtonSegment<String>(
                            value: h,
                            label: Text(h),
                          ))
                      .toList(),
                  selected: {
                    hariSegmen.contains(vm.selectedHari)
                        ? vm.selectedHari
                        : 'Semua'
                  },
                  onSelectionChanged: (s) => vm.setSelectedHari(s.first),
                ),
              ),
              const SizedBox(height: 8),

              // FilterChip untuk hari sisanya
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: hariChip.map((hari) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(hari),
                        selected: vm.selectedHari == hari,
                        onSelected: (_) => vm.setSelectedHari(hari),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 6),

              // Info count
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceMuted,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Menampilkan ${vm.jadwalList.length} jadwal',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (vm.selectedHari != 'Semua')
                      TextButton(
                        onPressed: () => vm.setSelectedHari('Semua'),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          foregroundColor: AppTheme.primaryColor,
                        ),
                        child: const Text('Reset Filter'),
                      ),
                  ],
                ),
              ),
              const Divider(height: 1),

              // Daftar jadwal
              Expanded(
                child: vm.jadwalList.isEmpty
                    ? Center(
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: EmptyStateWidget(
                              icon: Icons.event_busy_rounded,
                              title: 'Tidak ada jadwal ditemukan',
                              subtitle:
                                  'Belum ada jadwal untuk hari ${vm.selectedHari}.',
                            ),
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                        itemCount: vm.jadwalList.length,
                        itemBuilder: (context, index) {
                          final jadwal = vm.jadwalList[index];
                          return JadwalCard(
                            jadwal: jadwal,
                            showActions: true,
                            showHari: vm.selectedHari == 'Semua',
                            onEdit: () => _showEditJadwalSheet(context, jadwal),
                            onDelete: () => _showDeleteConfirmation(
                                context, jadwal.id, jadwal.namaPelanggan),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAddJadwalSheet(BuildContext context) {
    final vm = context.read<JadwalViewModel>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => JadwalFormSheet(
        onSave: (jadwal) => vm.addJadwal(jadwal),
      ),
    );
  }

  void _showEditJadwalSheet(BuildContext context, JadwalLaundry jadwal) {
    final vm = context.read<JadwalViewModel>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => JadwalFormSheet(
        jadwalToEdit: jadwal,
        onSave: (updated) => vm.updateJadwal(updated),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, String id, String nama) {
    final vm = context.read<JadwalViewModel>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Jadwal?'),
        content: Text('Yakin ingin menghapus jadwal "$nama"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              vm.deleteJadwal(id);
              Navigator.of(context).pop();
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

}

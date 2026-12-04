import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'info_promo_view_model.dart';
import '../../domain/models/info_laundry.dart';
import '../core/app_theme.dart';
import '../core/empty_state_widget.dart';
import '../core/info_form_sheet.dart';

/// Halaman Info & Promo: Fitur buatan sendiri dengan FilterChip
class InfoPromoScreen extends StatefulWidget {
  const InfoPromoScreen({super.key});

  @override
  State<InfoPromoScreen> createState() => _InfoPromoScreenState();
}

class _InfoPromoScreenState extends State<InfoPromoScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InfoPromoViewModel>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Info & Promo'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddInfoSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Tambah Info'),
      ),
      body: ListenableBuilder(
        listenable: context.read<InfoPromoViewModel>(),
        builder: (context, child) {
          final vm = context.read<InfoPromoViewModel>();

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

          final list = vm.infoList;
          final categories = vm.daftarKategori;

          return Column(
            children: [
              const SizedBox(height: 8),

              // Filter Kategori (FilterChip)
              if (categories.length > 1)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: categories
                        .map((kat) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(kat),
                                selected: vm.selectedKategori == kat,
                                onSelected: (_) => vm.setSelectedKategori(kat),
                              ),
                            ))
                        .toList(),
                  ),
                ),
              const SizedBox(height: 6),

              // Subtitle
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
                        'Menampilkan ${list.length} informasi',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star_rounded, size: 16, color: Colors.amber.shade700),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              'Penting di atas',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                fontStyle: FontStyle.italic,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),

              // Daftar Info & Promo
              Expanded(
                child: list.isEmpty
                    ? Center(
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: EmptyStateWidget(
                              icon: Icons.campaign_outlined,
                              title: 'Tidak ada info ditemukan',
                              subtitle: 'Belum ada info untuk kategori "${vm.selectedKategori}".',
                            ),
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          return _buildInfoCard(list[index], vm);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAddInfoSheet(BuildContext context) {
    final vm = context.read<InfoPromoViewModel>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => InfoFormSheet(
        availableCategories: vm.daftarKategori,
        onSave: (info) => vm.addInfo(info),
      ),
    );
  }

  void _bagikanPesan(BuildContext context, String pesan) {
    Clipboard.setData(ClipboardData(text: pesan));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Pesan info disalin ke clipboard'),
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

  void _showDeleteInfoDialog(
      BuildContext context, InfoPromoViewModel vm, InfoLaundry info) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Info?'),
        content: Text('Yakin ingin menghapus "${info.judul}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              vm.deleteInfo(info.id);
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

  Widget _buildInfoCard(InfoLaundry info, InfoPromoViewModel vm) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: info.isPenting ? const Color(0xFFFFF8F8) : AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: info.isPenting ? AppTheme.urgentRed.withAlpha(140) : AppTheme.outlineBorder,
          width: info.isPenting ? 1.4 : 1.0,
        ),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Kategori & Badge Penting + Aksi
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          info.kategori,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                      if (info.isPenting)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
                          decoration: BoxDecoration(
                            color: AppTheme.urgentRed,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.urgentRed.withAlpha(50),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.campaign_rounded, size: 14, color: Colors.white),
                              SizedBox(width: 4),
                              Text(
                                'PENTING',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),

                // Tombol Bagikan
                SizedBox(
                  width: 44,
                  height: 48,
                  child: IconButton(
                    icon: const Icon(Icons.share_outlined, size: 19),
                    tooltip: 'Bagikan Info',
                    color: AppTheme.primaryColor,
                    onPressed: () =>
                        _bagikanPesan(context, vm.buatPesanBagikan(info)),
                  ),
                ),

                // Tombol Toggle Penting
                SizedBox(
                  width: 44,
                  height: 48,
                  child: IconButton(
                    icon: Icon(
                      info.isPenting
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      color: info.isPenting
                          ? Colors.amber.shade700
                          : AppTheme.textSecondary,
                      size: 22,
                    ),
                    tooltip:
                        info.isPenting ? 'Tandai Biasa' : 'Tandai Penting',
                    onPressed: () => vm.togglePenting(info.id),
                  ),
                ),

                // Tombol Hapus
                SizedBox(
                  width: 44,
                  height: 48,
                  child: IconButton(
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 19,
                      color: Theme.of(context).colorScheme.error.withAlpha(180),
                    ),
                    tooltip: 'Hapus Info',
                    onPressed: () => _showDeleteInfoDialog(context, vm, info),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Judul
            Text(
              info.judul,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 6),

            // Deskripsi
            Text(
              info.deskripsi,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


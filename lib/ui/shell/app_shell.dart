import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repositories/cucian_order_repository.dart';
import '../home/home_screen.dart';
import '../jadwal/jadwal_screen.dart';
import '../checklist/checklist_screen.dart';
import '../info_promo/info_promo_screen.dart';
import '../core/app_theme.dart';

/// App Shell dengan NavigationBar 4 halaman.
/// Badge tab Checklist ikut berubah saat item dicentang.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    JadwalScreen(),
    ChecklistScreen(),
    InfoPromoScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppTheme.cardColor,
          border: Border(top: BorderSide(color: AppTheme.outlineBorder, width: 1)),
        ),
        child: ListenableBuilder(
          listenable: context.read<CucianOrderRepository>(),
          builder: (context, child) {
            final badgeCount = context.read<CucianOrderRepository>().aktifCount;

            return NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: (int index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Beranda',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.calendar_today_outlined),
                  selectedIcon: Icon(Icons.calendar_month_rounded),
                  label: 'Jadwal',
                ),
                NavigationDestination(
                  icon: Badge(
                    label: Text('$badgeCount'),
                    isLabelVisible: badgeCount > 0,
                    child: const Icon(Icons.checklist_rtl_outlined),
                  ),
                  selectedIcon: Badge(
                    label: Text('$badgeCount'),
                    isLabelVisible: badgeCount > 0,
                    child: const Icon(Icons.checklist_rounded),
                  ),
                  label: 'Checklist',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.campaign_outlined),
                  selectedIcon: Icon(Icons.campaign_rounded),
                  label: 'Info & Promo',
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'config/dependencies.dart';
import 'ui/shell/app_shell.dart';
import 'ui/core/app_theme.dart';

/// Root widget aplikasi Laundry Kilat.
/// Semua provider didaftarkan di buildDependencies() (config/dependencies.dart).
class LaundryKilatApp extends StatelessWidget {
  const LaundryKilatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return buildDependencies(
      child: MaterialApp(
        title: 'Laundry Kilat',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const AppShell(),
      ),
    );
  }
}

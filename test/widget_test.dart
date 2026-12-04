import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laundry_cepat/app.dart';

void main() {
  testWidgets('Aplikasi merender 4 tab dengan arsitektur baru', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const LaundryKilatApp());

    // Data service memakai Future.delayed — pompa hingga selesai
    await tester.pumpAndSettle(const Duration(seconds: 5));

    // 4 tab NavigationBar
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Jadwal'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Info & Promo'), findsOneWidget);
    // Tidak ada tab Pengaturan (spesifikasi: 4 tab)
    expect(find.text('Pengaturan'), findsNothing);
  });

  testWidgets('Navigasi ke tab Jadwal menampilkan daftar jadwal', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const LaundryKilatApp());
    await tester.pumpAndSettle(const Duration(seconds: 5));

    await tester.tap(find.text('Jadwal'));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    // Judul AppBar halaman jadwal
    expect(find.text('Jadwal Antar-Jemput'), findsOneWidget);
    // FAB tambah jadwal tersedia (fitur CRUD)
    expect(find.text('Tambah Jadwal'), findsOneWidget);
  });

  testWidgets('Navigasi ke tab Checklist menampilkan FAB Catat Cucian', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const LaundryKilatApp());
    await tester.pumpAndSettle(const Duration(seconds: 5));

    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.text('Checklist Cucian'), findsOneWidget);
    expect(find.text('Catat Cucian'), findsOneWidget);
  });

  testWidgets('Navigasi ke tab Info & Promo menampilkan daftar info', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const LaundryKilatApp());
    await tester.pumpAndSettle(const Duration(seconds: 5));

    await tester.tap(find.text('Info & Promo'));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.text('Tambah Info'), findsOneWidget);
  });
}

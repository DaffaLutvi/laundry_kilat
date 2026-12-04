# 🧺 Laundry Kilat

**Tema: Aplikasi Manajemen Laundry Kilat**

Laundry Kilat adalah aplikasi mobile untuk mengelola operasional bisnis laundry mulai dari penjadwalan antar-jemput, pencatatan order cucian dengan estimasi pengerjaan otomatis, hingga manajemen informasi promo dan layanan. Tema ini dipilih karena bisnis laundry memiliki alur kerja yang kompleks namun repetitif, sehingga sangat cocok untuk didigitalisasi guna meningkatkan efisiensi operasional. Dengan sistem estimasi waktu pengerjaan yang akurat dan penjadwalan antar-jemput yang terorganisir, pemilik laundry dapat memberikan layanan yang lebih cepat dan terpercaya kepada pelanggan.

---

## 📊 Pemetaan Model Data

| Kategori | Model | Deskripsi | Fields |
|:---------|:------|:----------|:-------|
| **Data Utama** | `JadwalLaundry` | Jadwal antar-jemput cucian pelanggan | `id`, `namaPelanggan`, `alamat`, `hari`, `jam`, `jenisLayanan` |
| **Data Aksi** | `CucianOrder` | Order cucian yang perlu diproses (ada status selesai/belum) | `id`, `namaPelanggan`, `beratKg`, `jenisLayanan`, `isDone` |
| **Data Informasi** | `InfoLaundry` | Informasi promo, paket, tips, dan estimasi layanan | `id`, `judul`, `deskripsi`, `kategori`, `isPenting` |

**Alasan Pemetaan:**
- **JadwalLaundry** sebagai data utama karena merepresentasikan core business process (penjadwalan antar-jemput)
- **CucianOrder** sebagai data aksi karena memiliki status yang bisa berubah (isDone) dan perlu diproses dalam checklist
- **InfoLaundry** sebagai data informasi karena bersifat read-only dan tidak memiliki status aksi

---

## 🎨 Fitur Buatan Sendiri: **Info & Promo**

Halaman **Info & Promo** adalah fitur custom yang memungkinkan pengelolaan informasi komprehensif tentang layanan laundry, meliputi:

### Kategori Informasi
- **Promo**: Diskon dan penawaran khusus (contoh: "Diskon 20% Pelanggan Baru")
- **Paket**: Paket langganan bulanan atau spesial (contoh: "Paket 30kg Hemat Bulanan")
- **Layanan**: Detail layanan yang tersedia (contoh: "Layanan Kilat 3 Jam")
- **Estimasi**: Informasi waktu pengerjaan standar per jenis layanan
- **Tips**: Tips perawatan pakaian untuk pelanggan

### Fitur Utama
1. **Filter Multi-Kategori**: Menggunakan `FilterChip` untuk menyaring info berdasarkan kategori (`Semua`, `Promo`, `Paket`, `Layanan`, `Estimasi`, `Tips`)
2. **Prioritas "Penting"**: Informasi penting ditampilkan di atas dengan badge visual dan auto-sort
3. **CRUD Lengkap**: Tambah, hapus, dan toggle status penting
4. **Share ke Clipboard**: Format pesan profesional dengan branding untuk dibagikan ke pelanggan
5. **Jumlah Info Dinamis**: Menampilkan jumlah informasi yang sesuai filter aktif secara langsung

### Manfaat Bisnis
- Memudahkan komunikasi promo/layanan ke pelanggan
- Memberikan transparansi estimasi pengerjaan
- Meningkatkan engagement dengan tips perawatan pakaian
- Mendukung strategi marketing dengan sistem prioritas

---

## 🏗️ Arsitektur Aplikasi

Aplikasi menggunakan **arsitektur berlapis (Layered Architecture)** dengan pemisahan layer yang ketat:

```
View (UI Layer)
  ↓ context.read<ViewModel>()
ViewModel (Presentation Logic)
  ↓ Repository injection
Repository (Data Management + ChangeNotifier)
  ↓ Service injection
Service (Data Source dengan Future.delayed)
```

### Dependency Injection
Semua dependency didaftarkan di `lib/config/dependencies.dart` menggunakan `MultiProvider` dan `ChangeNotifierProxyProvider` untuk memastikan reaktivitas penuh.

### State Management
- **ChangeNotifier** di Repository untuk reactive updates
- **ListenableBuilder** di semua View untuk render state
- **Repository Listeners** di ViewModel untuk cross-tab updates

---

## 📱 Screenshot Aplikasi

### 1. Tab Beranda (Home)

![Tab Beranda - Ringkasan & Jadwal](screenshot/Screenshot%202026-12-04%20145949.png)
![Tab Beranda - Daftar Pekerjaan Hari Ini](screenshot/Screenshot%202026-12-04%20145839.png)

**Fitur:**
- Ringkasan statistik cucian (Total 8, Aktif 5, Selesai 3) dengan progress bar (38%)
- Jadwal antar-jemput hari ini (contoh: jadwal `Ibu rahma` pukul `17:00`)
- Pekerjaan Hari Ini dengan daftar cucian aktif (`Budi Santoso`, `Ibu Ani Suryani`, `Pak Joko Widodo`, `Mbak Citra Ayu`, `Kak Aldi Firmansyah`) yang dapat dicentang langsung dari Beranda

---

### 2. Tab Jadwal

![Tab Jadwal](screenshot/Screenshot%202026-12-04%20145956.png)
![Form Tambah Jadwal Baru](screenshot/Screenshot%202026-12-04%20145936.png)

**Fitur:**
- `SegmentedButton` untuk filter (`Semua`, `Senin`, `Selasa`, `Rabu`) + `FilterChip` untuk hari lainnya (`Kamis`, `Jumat`, `Sabtu`, `Minggu`)
- Kartu jadwal dengan badge jenis layanan (`Jemput`, `Antar`, `Ambil di Toko`)
- FAB `+ Tambah Jadwal` untuk membuka form tambah jadwal baru
- Aksi `Ubah` dan `Hapus` pada setiap kartu jadwal

---

### 3. Tab Checklist

![Tab Checklist](screenshot/Screenshot%202026-12-04%20150003.png)
![Form Catat Cucian Masuk](screenshot/Screenshot%202026-12-04%20150010.png)

**Fitur:**
- Daftar **Cucian Aktif (Proses)** dengan jumlah badge dan grup **Selesai**
- Checkbox untuk toggle status selesai
- Kalkulator **Estimasi Selesai Otomatis** pada form Catat Cucian Masuk (contoh: `~24 Jam`)
- Tombol bagikan (share) pesan ke clipboard dan hapus item
- Badge reaktif (`5`) di tab navigasi Checklist

---

### 4. Tab Info & Promo

![Tab Info & Promo](screenshot/Screenshot%202026-12-04%20150021.png)
![Form Tambah Info & Promo](screenshot/Screenshot%202026-12-04%20150027.png)

**Fitur:**
- `FilterChip` untuk kategori (`Semua`, `Promo`, `Paket`, `Layanan`, `Estimasi`, `Tips`)
- Badge visual `PENTING` untuk info prioritas (auto-sort di atas)
- Tombol share info ke clipboard, toggle bintang penting, dan hapus
- FAB `+ Tambah Info` untuk membuka form tambah info & promo

---

### 5. Beranda: Sebelum Item Dicentang

![Beranda Sebelum Item Dicentang - Ringkasan](screenshot/Screenshot%202026-12-04%20145831.png)
![Beranda Sebelum Item Dicentang - Daftar Item](screenshot/Screenshot%202026-12-04%20145839.png)

**Status:**
- Cucian (`Budi Santoso`, `Ibu Ani Suryani`, `Pak Joko Widodo`, `Mbak Citra Ayu`, `Kak Aldi Firmansyah`) belum dicentang (`isDone: false`)
- Statistik pada Ringkasan Hari Ini: Total `8`, Aktif `5`, Selesai `3` (`3 dari 8 selesai`)
- Progress bar: `38%` dan badge Checklist pada NavigationBar menunjukkan `5`

---

### 6. Beranda: Sesudah Item Dicentang

> **TODO**: Screenshot Beranda sesudah sebuah item dicentang belum tersedia di folder `screenshot/`. Silakan ambil screenshot Beranda setelah mencentang salah satu checkbox cucian agar perubahan statistik, progress bar, dan status item terlihat.

---

## 🧪 Hasil Flutter Test

![Hasil Flutter Test](screenshot/Screenshot%202026-12-04%20151624.png)

```
PS D:\Tugas Kuliah\Semester 5\Pemrograman Perangkat Mobile\Repository_Tugas\laundry_kilat> flutter test
00:14 +12: All tests passed!
```

### Unit Test: `test/info_promo_view_model_test.dart`

**Test Cases (8 tests):**
1. ✅ Initial state should be not loading and no error
2. ✅ Load should set isLoading to true then false
3. ✅ Load should populate info list from repository
4. ✅ setSelectedKategori should update selected kategori
5. ✅ daftarKategori should include "Semua" and other categories
6. ✅ Selecting "Semua" should return all info
7. ✅ ViewModel should notify listeners on load
8. ✅ ViewModel should notify listeners on kategori change

### Widget Test: `test/widget_test.dart`

**Test Cases (4 tests):**
1. ✅ Aplikasi merender 4 tab dengan arsitektur baru
2. ✅ Navigasi ke tab Jadwal menampilkan daftar jadwal
3. ✅ Navigasi ke tab Checklist menampilkan FAB Catat Cucian
4. ✅ Navigasi ke tab Info & Promo menampilkan daftar info

### Summary

```
Total Tests: 12
Passed: 12 (100%)
Failed: 0
Duration: 00:14
```

**Coverage:**
- ✅ ViewModel lifecycle (isLoading, error, load)
- ✅ Repository integration
- ✅ State management (ChangeNotifier)
- ✅ Filter dan kategori logic
- ✅ UI rendering (4 tabs dengan NavigationBar)
- ✅ Navigation antar tab
- ✅ FAB availability di setiap screen

---

## 🛠️ Teknologi yang Digunakan

### Dependencies
```yaml
dependencies:
  flutter: sdk: flutter
  provider: ^6.1.5+1          # State management & dependency injection
  intl: ^0.20.3               # Format tanggal Indonesia
  google_fonts: ^9.0.0        # Font Poppins untuk premium UI
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test: sdk: flutter
  flutter_lints: ^6.0.0
```

### Design System
- **Material 3** dengan custom theme
- **Color Palette**: 20+ warna termasuk service-specific colors
- **Typography**: Google Fonts Poppins
- **Gradients**: Primary & ringkasan gradients
- **Shadows**: Card & elevated shadows untuk depth
- **Spacing**: Kelipatan 8 untuk consistency

---

## 📂 Struktur Folder

```
lib/
├── main.dart
├── app.dart
├── config/
│   └── dependencies.dart              # Dependency injection (MultiProvider)
├── domain/
│   └── models/
│       ├── jadwal_laundry.dart        # Model data utama
│       ├── cucian_order.dart          # Model data aksi (dengan copyWith)
│       └── info_laundry.dart          # Model data informasi
├── data/
│   ├── services/
│   │   └── laundry_kilat_service.dart # Service (Future.delayed, 5+ data)
│   └── repositories/
│       ├── jadwal_laundry_repository.dart    # Repository + CRUD
│       ├── cucian_order_repository.dart      # ChangeNotifier + CRUD
│       └── info_laundry_repository.dart      # Repository + CRUD
└── ui/
    ├── shell/
    │   └── app_shell.dart             # NavigationBar 4 tabs
    ├── core/
    │   ├── app_theme.dart             # Material 3 theme
    │   ├── jadwal_card.dart           # Reusable widget
    │   ├── cucian_tile.dart           # Reusable widget
    │   ├── info_card.dart             # Reusable widget
    │   ├── jadwal_form_sheet.dart     # Form tambah/edit jadwal
    │   ├── cucian_form_sheet.dart     # Form tambah cucian
    │   ├── info_form_sheet.dart       # Form tambah info
    │   ├── pengaturan_estimasi_dialog.dart  # Dialog pengaturan jam
    │   ├── empty_state_widget.dart    # Empty state
    │   └── date_helper.dart           # Helper format tanggal
    ├── home/
    │   ├── home_screen.dart           # Tab Beranda
    │   └── home_view_model.dart       # ViewModel Beranda
    ├── jadwal/
    │   ├── jadwal_screen.dart         # Tab Jadwal
    │   └── jadwal_view_model.dart     # ViewModel Jadwal
    ├── checklist/
    │   ├── checklist_screen.dart      # Tab Checklist
    │   └── checklist_view_model.dart  # ViewModel Checklist
    └── info_promo/
        ├── info_promo_screen.dart     # Tab Info & Promo
        └── info_promo_view_model.dart # ViewModel Info & Promo

test/
├── info_promo_view_model_test.dart    # 8 unit tests
└── widget_test.dart                   # 4 widget tests
```

---

## 🚀 Cara Menjalankan Aplikasi

### Prerequisites
- Flutter SDK ^3.13.7
- Dart SDK (included in Flutter)
- Android Studio / VS Code dengan Flutter extension

### Langkah-langkah

1. **Clone repository**
   ```bash
   cd laundry_kilat
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run aplikasi**
   ```bash
   flutter run
   ```
   Atau tekan **F5** di VS Code / Android Studio

4. **Run tests**
   ```bash
   flutter test
   ```

5. **Static analysis**
   ```bash
   flutter analyze
   ```

---

## ✨ Fitur Unggulan

### 1. **Reactive State Management**
- Repository listeners untuk cross-tab updates
- Badge tab Checklist update otomatis saat item ditoggle
- Beranda refresh otomatis saat CRUD di tab lain

### 2. **Kalkulator Estimasi Otomatis**
- Hitung estimasi jam berdasarkan jenis layanan dan berat
- Target waktu selesai real-time
- Pengaturan lama pengerjaan per jenis layanan (customizable)

### 3. **Share Mechanism**
- Clipboard.setData() + SnackBar (no external dependency)
- Format pesan profesional dengan branding
- Tersedia di Checklist dan Info & Promo

### 4. **Premium Material 3 UI**
- 20+ warna dengan service-specific colors
- Gradients dan shadows untuk depth
- AnimatedContainer untuk transisi halus
- Typography konsisten dengan Poppins font

### 5. **CRUD Lengkap**
- Jadwal: Tambah, Edit, Delete dengan konfirmasi
- Checklist: Tambah, Toggle status, Delete
- Info: Tambah, Toggle penting, Delete

---

## 📋 Checklist Requirement

### ✅ Spesifikasi Akademik (7 Poin)

| No | Requirement | Status | Lokasi |
|:--:|:-----------|:------:|:-------|
| 1 | Arsitektur berlapis (View → ViewModel → Repository → Service) | ✅ | Semua layer terpisah |
| 2 | Domain models (final fields, fromJson, copyWith) | ✅ | `lib/domain/models/` |
| 3 | Service (Future.delayed, 5+ data) | ✅ | `lib/data/services/` |
| 4 | Repository data aksi extends ChangeNotifier | ✅ | `CucianOrderRepository` |
| 5 | Dependency injection (MultiProvider) | ✅ | `lib/config/dependencies.dart` |
| 6 | 4 halaman (SegmentedButton, Checkbox, badge) | ✅ | `lib/ui/*/` |
| 7 | ViewModel (isLoading, error, load) + ListenableBuilder | ✅ | Semua ViewModel |
| 8 | Unit test (1 untuk fitur custom) | ✅ | `test/info_promo_view_model_test.dart` |

### ✅ README.md Requirements

| Requirement | Status | Lokasi |
|:-----------|:------:|:-------|
| Nama aplikasi dan tema + alasan | ✅ | Bagian header |
| Tabel pemetaan model | ✅ | Tabel di atas |
| Penjelasan fitur buatan sendiri | ✅ | Section "Info & Promo" |
| Screenshot setiap tab (4) | ✅ | Section "Screenshot Aplikasi" |
| Screenshot Beranda sebelum item dicentang | ✅ | Section 5 ("Beranda: Sebelum Item Dicentang") |
| Screenshot Beranda sesudah item dicentang | ⚠️ | Belum ada di folder `screenshot/` |
| Hasil flutter test | ✅ | Section "Hasil Flutter Test" |

---

## 👨‍💻 Developer

**Nama**: Daffa Lutvi Mahendra  
**NIM**: 20240040142  
**Mata Kuliah**: Pemrograman Perangkat Mobile  
**Semester**: 5  

---

## 📄 Lisensi

Proyek ini dibuat untuk keperluan akademik Pemrograman Perangkat Mobile.

---

## 🙏 Acknowledgments

- Flutter Team untuk framework yang luar biasa
- Material Design 3 untuk design system
- Provider package untuk state management
- Google Fonts untuk Poppins font

---

**Made with ❤️ and ☕ for Laundry Kilat**

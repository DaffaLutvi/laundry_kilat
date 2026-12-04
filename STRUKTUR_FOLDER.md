# Struktur Folder Aplikasi Laundry Kilat

Aplikasi ini mengimplementasikan **arsitektur berlapis** (View, ViewModel, Repository, Service) sesuai panduan resmi Flutter.

## 📁 Struktur Folder

```
lib/
├── main.dart                           # Entry point aplikasi
├── app.dart                            # Root widget dengan dependencies + theme
├── config/
│   └── dependencies.dart               # MultiProvider untuk Service, Repository, ViewModel
├── domain/
│   └── models/
│       ├── jadwal_laundry.dart         # Model Data Utama
│       ├── cucian_order.dart           # Model Data Aksi (dengan copyWith)
│       └── info_laundry.dart           # Model Data Informasi
├── data/
│   ├── services/
│   │   └── laundry_kilat_service.dart  # Service dengan Future.delayed() (simulasi server)
│   └── repositories/
│       ├── jadwal_laundry_repository.dart      # Repository data utama
│       ├── cucian_order_repository.dart        # Repository data aksi (ChangeNotifier)
│       └── info_laundry_repository.dart        # Repository data informasi
└── ui/
    ├── core/                           # Komponen UI bersama (theme, widgets, utils)
    │   ├── app_theme.dart              # Material 3 theme dengan Google Fonts Poppins
    │   ├── date_helper.dart            # Helper tanggal & hari Indonesia
    │   └── empty_state_widget.dart     # Widget empty state universal
    ├── shell/
    │   └── app_shell.dart              # NavigationBar 4 halaman dengan badge
    ├── home/
    │   ├── home_view_model.dart        # ViewModel Beranda
    │   └── home_screen.dart            # View Beranda
    ├── jadwal/
    │   ├── jadwal_view_model.dart      # ViewModel Jadwal
    │   └── jadwal_screen.dart          # View Jadwal (SegmentedButton)
    ├── checklist/
    │   ├── checklist_view_model.dart   # ViewModel Checklist
    │   └── checklist_screen.dart       # View Checklist (CheckboxListTile)
    └── info_promo/
        ├── info_promo_view_model.dart  # ViewModel Info & Promo
        └── info_promo_screen.dart      # View Info & Promo (Fitur Sendiri)

test/
└── info_promo_view_model_test.dart     # Test untuk InfoPromoViewModel (8 tests ✓)
```

## ✅ Implementasi Lengkap

### 1. ✅ Arsitektur Berlapis
- **View**: UI layer (4 halaman) dengan styling Material 3 modern
- **ViewModel**: State management dengan `ChangeNotifier`, berisi `isLoading`, `error`, dan `load()`
- **Repository**: Data access layer
- **Service**: Data source dengan `Future.delayed()` simulasi server

### 2. ✅ Tiga Model Domain
1. **JadwalLaundry** (Data Utama): Jadwal antar-jemput cucian
   - Semua field `final`
   - Dilengkapi `fromJson()`

2. **CucianOrder** (Data Aksi): Order cucian yang perlu diproses
   - Semua field `final`
   - Dilengkapi `fromJson()` dan **`copyWith()`**

3. **InfoLaundry** (Data Informasi): Promo, paket, tips, estimasi
   - Semua field `final`
   - Dilengkapi `fromJson()`

### 3. ✅ Empat Halaman dengan NavigationBar

#### 1. **Beranda** (`home/`)
- Menggabungkan data dari **2 repository**:
  - `JadwalLaundryRepository`: Jadwal hari ini
  - `CucianOrderRepository`: Order cucian yang belum selesai
- **UI Premium**: AppBar custom dengan greeting, card dengan shadow & rounded corners, badge counts
- Menggunakan `ListenableBuilder` untuk reactive UI

#### 2. **Jadwal** (`jadwal/`)
- Menampilkan data utama dengan **SegmentedButton** (4 segmen: Semua, Senin, Selasa, Rabu)
- **FilterChip** tambahan untuk hari sisanya (Kamis-Minggu)
- **Card dengan styling**: Badge jam vertikal, badge jenis layanan berwarna, icon per layanan
- Filter jadwal per hari
- Data dari `JadwalLaundryRepository`

#### 3. **Checklist** (`checklist/`)
- Menampilkan data aksi dengan **CheckboxListTile** custom styled
- **AnimatedContainer** untuk transisi smooth saat dicentang
- Item yang dicentang pindah ke bagian **Selesai** dengan background hijau
- Badge "Tuntas" untuk item selesai dengan strikethrough text
- Badge di tab menampilkan jumlah item belum selesai (reaktif)
- Data dari `CucianOrderRepository`

#### 4. **Info & Promo** (`info_promo/`) - **Fitur Buatan Sendiri**
- Menampilkan informasi promo, paket, tips, estimasi
- **FilterChip** untuk filter kategori
- **Badge PENTING** mencolok dengan shadow & icon untuk item penting
- **Card dengan border khusus** untuk info penting (merah)
- Badge kategori dengan warna brand
- Data dari `InfoLaundryRepository`

### 4. ✅ Service dengan Future.delayed()
**LaundryKilatService** menyediakan 3 metode:
- `fetchJadwal()` → 7 data jadwal (delay 600ms)
- `fetchCucianOrders()` → 8 data order (delay 700ms)
- `fetchInfoLaundry()` → 6 data info (delay 500ms)

### 5. ✅ ViewModel untuk Setiap Halaman
Semua ViewModel extends `ChangeNotifier` dengan:
- `bool isLoading`
- `String? error`
- `Future<void> load()`
- Menggunakan `ListenableBuilder` di View

### 6. ✅ Dependencies dengan MultiProvider
File `config/dependencies.dart`:
- Daftarkan Service, Repository, ViewModel
- Gunakan `context.read<T>()` untuk akses di View

### 7. ✅ Repository Data Aksi sebagai ChangeNotifier
**CucianOrderRepository** adalah `ChangeNotifier`:
- Ketika item di-toggle di Checklist, Beranda ikut update
- **Badge di tab Checklist otomatis berubah** saat ada perubahan

### 8. ✅ Test
File `test/info_promo_view_model_test.dart`:
- 8 test cases untuk `InfoPromoViewModel`
- Semua test **PASSED** ✓

## 🎨 UI/UX Premium

### Design System
- **Material 3** dengan Google Fonts Poppins
- **Warna Brand**: Toska/Biru Laut modern (#007A87)
- **Rounded Corners**: 12-16px untuk consistency
- **Shadow**: Ambient shadow bertingkat untuk depth
- **Spacing**: Kelipatan 4px/8px untuk rhythm

### Komponen UI
- ✅ **AppBar custom** dengan greeting & date
- ✅ **Card dengan shadow** dan border subtle
- ✅ **Badge** berwarna untuk kategori/status
- ✅ **Icon semantik** per jenis layanan
- ✅ **Empty state widget** dengan illustrasi
- ✅ **Loading & error state** yang proper
- ✅ **AnimatedContainer** untuk smooth transitions
- ✅ **NavigationBar badge** yang reaktif

### Warna Semantik
| Jenis | Background | Foreground | Icon |
|-------|------------|------------|------|
| Jemput | Yellow | Orange | call_received |
| Antar | Light Blue | Blue | local_shipping |
| Ambil di Toko | Teal | Teal | storefront |
| Cuci Kering | Light Blue | Blue | dry_cleaning |
| Cuci Setrika | Purple | Purple | iron |
| Setrika Saja | Yellow | Orange | checkroom |
| Selesai | Light Green | Green | check_circle |
| Penting | Light Red | Red | campaign |

## 🚀 Cara Menjalankan

```bash
# Install dependencies
flutter pub get

# Run aplikasi
flutter run

# Run tests
flutter test test/info_promo_view_model_test.dart
```

## 📱 Fitur Aplikasi

1. **Reactive UI**: Perubahan data otomatis update UI
2. **Badge Tab Reaktif**: Menampilkan jumlah cucian belum selesai
3. **Filter & Segmentasi**: SegmentedButton dan FilterChip
4. **Loading State**: CircularProgressIndicator dengan proper placement
5. **Error Handling**: Tampilan error dengan tombol retry
6. **Pull to Refresh**: RefreshIndicator (optional di Beranda)
7. **Material 3**: Design modern dengan Material You
8. **Smooth Animations**: AnimatedContainer untuk transisi checkbox
9. **Empty States**: Widget kosong yang informatif
10. **Badge System**: Visual indicators untuk status & kategori

## 🎯 Tema Aplikasi
**Laundry Kilat** - Aplikasi manajemen laundry kilat untuk tracking:
- Jadwal antar-jemput cucian pelanggan (dengan hari & jam)
- Order cucian yang sedang diproses (dengan berat & jenis layanan)
- Informasi promo, paket, tips, dan estimasi pengerjaan

---
**Dibuat dengan** ❤️ **mengikuti arsitektur berlapis Flutter + UI Premium Material 3**


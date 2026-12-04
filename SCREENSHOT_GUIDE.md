# 📸 Panduan Mengambil Screenshot

Untuk melengkapi README.md, Anda perlu mengambil **6 screenshot** berikut:

---

## 🎯 Screenshot yang Diperlukan

### 1. **01_beranda.png** - Tab Beranda (Home)
**Cara:**
1. Jalankan app: `flutter run` atau tekan F5 di IDE
2. Pastikan sudah di tab Beranda (tab pertama aktif)
3. Tunggu data selesai loading
4. Screenshot harus menampilkan:
   - ✅ Kartu ringkasan gradient (total/aktif/selesai + progress bar)
   - ✅ Section "Jadwal Hari Ini" dengan 1-2 jadwal
   - ✅ Section "Pekerjaan Hari Ini" dengan beberapa cucian
   - ✅ NavigationBar di bawah dengan tab "Beranda" aktif

**Lokasi save**: `screenshots/01_beranda.png`

---

### 2. **02_jadwal.png** - Tab Jadwal
**Cara:**
1. Tap tab "Jadwal" di NavigationBar
2. Pastikan SegmentedButton terlihat (Semua/Senin/Selasa/Rabu)
3. Scroll sedikit agar terlihat beberapa kartu jadwal
4. Screenshot harus menampilkan:
   - ✅ AppBar "Jadwal Antar-Jemput"
   - ✅ SegmentedButton dengan 4 segmen
   - ✅ FilterChip untuk hari lainnya (Kamis/Jumat/Sabtu/Minggu)
   - ✅ 2-3 kartu jadwal dengan ikon berbeda (Jemput/Antar/Ambil)
   - ✅ FAB "Tambah Jadwal"
   - ✅ NavigationBar dengan tab "Jadwal" aktif

**Lokasi save**: `screenshots/02_jadwal.png`

---

### 3. **03_checklist.png** - Tab Checklist
**Cara:**
1. Tap tab "Checklist" di NavigationBar
2. Screenshot harus menampilkan:
   - ✅ AppBar "Checklist Cucian" dengan icon settings (tune)
   - ✅ Section "Cucian Aktif (Proses)" dengan badge count
   - ✅ 2-3 tile cucian dengan checkbox unchecked
   - ✅ Divider
   - ✅ Section "Selesai" dengan 1-2 tile dengan checkbox checked (warna hijau)
   - ✅ FAB "Catat Cucian"
   - ✅ Badge angka di tab Checklist (NavigationBar)

**Lokasi save**: `screenshots/03_checklist.png`

---

### 4. **04_info_promo.png** - Tab Info & Promo
**Cara:**
1. Tap tab "Info & Promo" di NavigationBar
2. Screenshot harus menampilkan:
   - ✅ AppBar "Info & Promo"
   - ✅ FilterChip untuk kategori (Semua/Promo/Paket/Tips/Estimasi/Layanan)
   - ✅ Subtitle "Menampilkan X informasi" + "Penting di atas"
   - ✅ 2-3 card info dengan badge "⭐ PENTING" di yang penting
   - ✅ FAB "Tambah Info"
   - ✅ NavigationBar dengan tab "Info & Promo" aktif

**Lokasi save**: `screenshots/04_info_promo.png`

---

### 5. **05_beranda_before.png** - Beranda SEBELUM Item Dicentang
**Cara:**
1. Kembali ke tab "Beranda"
2. Pastikan ada cucian yang **BELUM** dicentang (checkbox kosong)
3. Screenshot harus menampilkan:
   - ✅ Kartu ringkasan dengan statistik tertentu (mis: Total 8, Aktif 5, Selesai 3)
   - ✅ Progress bar menunjukkan persentase (mis: 37.5%)
   - ✅ Section "Pekerjaan Hari Ini" dengan 1 cucian yang checkbox-nya **UNCHECKED**
   - ✅ Highlight/circle item yang akan dicentang (optional, bisa edit di luar)

**Lokasi save**: `screenshots/05_beranda_before.png`

---

### 6. **06_beranda_after.png** - Beranda SESUDAH Item Dicentang
**Cara:**
1. Masih di tab "Beranda"
2. **TAP checkbox** pada cucian yang sebelumnya belum dicentang
3. LANGSUNG screenshot setelah checkbox berubah
4. Screenshot harus menampilkan:
   - ✅ Kartu ringkasan dengan statistik yang **BERUBAH** (mis: Total 8, Aktif 4, Selesai 4)
   - ✅ Progress bar menunjukkan persentase yang **MENINGKAT** (mis: 50%)
   - ✅ Item yang dicentang sekarang berwarna **HIJAU** dengan teks **DICORET**
   - ✅ Checkbox item tersebut sekarang **CHECKED** (centang hijau)

**Lokasi save**: `screenshots/06_beranda_after.png`

---

## 🛠️ Tips Mengambil Screenshot

### Untuk Emulator Android Studio:
1. Gunakan keyboard shortcut: `Ctrl + S` (Windows) atau `Cmd + S` (Mac)
2. Atau klik icon camera di toolbar samping emulator
3. File tersimpan otomatis di folder emulator screenshots

### Untuk Physical Device:
1. Android: `Volume Down + Power` bersamaan
2. iOS: `Side Button + Volume Up` bersamaan

### Untuk Chrome DevTools (Flutter Web):
1. `F12` untuk buka DevTools
2. `Ctrl + Shift + P` → "Capture screenshot"

---

## 📐 Spesifikasi Screenshot

**Rekomendasi:**
- **Resolution**: Minimal 1080x2400 (Full HD)
- **Format**: PNG (untuk kualitas terbaik)
- **Orientation**: Portrait (vertical)
- **Device**: Pixel 5, Pixel 6, atau device modern lainnya

---

## 📂 Struktur Folder Final

Setelah semua screenshot diambil:

```
laundry_kilat/
├── screenshots/
│   ├── 01_beranda.png
│   ├── 02_jadwal.png
│   ├── 03_checklist.png
│   ├── 04_info_promo.png
│   ├── 05_beranda_before.png
│   └── 06_beranda_after.png
└── README.md
```

---

## ✅ Checklist

Setelah selesai mengambil screenshot, cek:

- [ ] `01_beranda.png` - Beranda dengan ringkasan + jadwal + cucian
- [ ] `02_jadwal.png` - Tab Jadwal dengan SegmentedButton
- [ ] `03_checklist.png` - Tab Checklist dengan grup Aktif & Selesai
- [ ] `04_info_promo.png` - Tab Info & Promo dengan FilterChip
- [ ] `05_beranda_before.png` - Beranda sebelum item dicentang (checkbox unchecked)
- [ ] `06_beranda_after.png` - Beranda sesudah item dicentang (checkbox checked, stats berubah)

---

## 🎨 Optional: Edit Screenshot

Jika ingin lebih profesional:

1. **Tambah border/shadow**: Beri frame hitam tipis atau shadow
2. **Highlight penting**: Circle/arrow untuk poin penting
3. **Crop**: Potong area yang tidak perlu (status bar, dll)
4. **Compress**: Gunakan TinyPNG untuk reduce file size

**Tools rekomendasi:**
- Figma (gratis, online)
- Photopea (gratis, online, mirip Photoshop)
- GIMP (gratis, desktop)

---

## 🚀 Langkah Final

Setelah semua screenshot ada:

1. ✅ Copy 6 file PNG ke folder `screenshots/`
2. ✅ Buka `README.md`
3. ✅ Verifikasi path gambar sudah benar
4. ✅ Commit ke git:
   ```bash
   git add screenshots/ README.md
   git commit -m "docs: add screenshots to README"
   ```

---

**Happy Screenshot! 📸✨**

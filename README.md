# ⏱️ RuMe Cube Timer

A sleek, responsive, and distraction-free Rubik's Cube speedcubing timer built with **Flutter**. Designed for speedcubers of all skill levels, featuring WCA-compliant scrambles, inspection countdown, real-time average statistics, and local solve persistence.

---

## ✨ Fitur Utama (Features)

- **⚡ Presisi Tinggi & Tampilan Responsif**: Timer akurat hingga seperseratus detik (millisecond) dengan tipografi *tabular figures* agar angka tidak bergetar (*jitter-free*) saat berjalan.
- **🔍 WCA 15-Second Inspection**: Mode hitung mundur inspeksi 15 detik resmi dengan proteksi otomatis DNF (*Did Not Finish*) jika waktu inspeksi habis.
- **🔀 Generator Scramble 3x3 Resmi**: Menghasilkan 20 gerakan scramble acak yang mematuhi aturan WCA (mencegah langkah berulang pada sisi atau sumbu berlawanan seperti `R L R`). Scramble dapat di-copy dengan mudah.
- **📊 Statistik Average Real-Time**: Perhitungan rata-rata otomatis dengan *trimmed mean* standar kompetisi:
  - **Ao5** (Average of 5)
  - **Ao12** (Average of 12)
  - **Ao50** (Average of 50)
  - **Ao100** (Average of 100)
  - Penanganan otomatis status **DNF** sesuai aturan WCA.
- **📜 Riwayat Solve & Manajemen Data**:
  - Menyimpan catatan waktu, scramble, dan timestamp secara lokal menggunakan `shared_preferences`.
  - Fitur hapus per-solve atau hapus semua riwayat dengan dialog konfirmasi keamanan agar data tidak sengaja terhapus.
- **⌨️ Kontrol Fleksibel**:
  - **Keyboard (Desktop / Web)**: Tekan atau lepas tombol `SPACE` untuk kontrol intuitif layaknya *stackmat timer*.
  - **Touch / Tap (Mobile / Layar Sentuh)**: Ketuk layar untuk memulai inspeksi, menyelesaikan, dan menghentikan timer.
- **🌙 Desain Modern AMOLED Dark**: Mengurangi kelelahan mata saat sesi latihan panjang dan hemat baterai pada layar OLED/AMOLED.

---

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev/) (Channel stable, Material 3)
- **Language**: [Dart](https://dart.dev/)
- **State & Storage**: Flutter StatefulWidgets & [`shared_preferences`](https://pub.dev/packages/shared_preferences)
- **Platform Support**: Android, iOS, Windows, macOS, Linux, Web

---

## 📁 Struktur Direktori (Project Structure)

```text
cube_timer/
├── lib/
│   ├── main.dart                  # Titik masuk aplikasi & konfigurasi tema navigasi
│   ├── models/
│   │   └── solve.dart             # Model data solve (waktu, scramble, DNF, timestamp)
│   ├── screens/
│   │   ├── timer_screen.dart      # Halaman utama timer & mode inspeksi
│   │   └── history_screen.dart    # Halaman riwayat catatan waktu & opsi hapus
│   ├── services/
│   │   └── storage_service.dart   # Layanan penyimpanan lokal (shared_preferences)
│   ├── utils/
│   │   ├── averages_calculator.dart # Perhitungan Ao5, Ao12, Ao50, Ao100
│   │   ├── scramble_generator.dart  # Generator acak scramble 3x3
│   │   └── time_formatter.dart      # Pemformat waktu durasi dan tanggal
│   └── widgets/
│       ├── history_item.dart      # Kartu item riwayat solve
│       ├── scramble_widget.dart   # Tampilan scramble interaktif
│       └── timer_display.dart     # Tampilan digital waktu timer
├── test/                          # Unit testing untuk utils dan model
├── pubspec.yaml                   # Konfigurasi dependensi proyek
├── .gitignore                     # Aturan git ignore multi-platform lengkap
└── README.md                      # Dokumentasi proyek
```

---

## 🚀 Memulai (Getting Started)

### Prasyarat (Prerequisites)
Pastikan Anda telah menginstal:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versi 3.9.0 atau yang lebih baru)
- Git

### Instalasi & Menjalankan Aplikasi

1. **Clone repositori**:
   ```bash
   git clone https://github.com/username/cube_timer.git
   cd cube_timer
   ```

2. **Unduh dependensi (dependencies)**:
   ```bash
   flutter pub get
   ```

3. **Jalankan pengujian (Unit Tests)**:
   ```bash
   flutter test
   ```

4. **Jalankan aplikasi**:
   - Untuk **Desktop (Windows)**:
     ```bash
     flutter run -d windows
     ```
   - Untuk **Web**:
     ```bash
     flutter run -d chrome
     ```
   - Untuk **Android / iOS**:
     ```bash
     flutter run
     ```

---

## 🎮 Cara Menggunakan (Controls)

| Aksi | Sentuhan Layar (Touch) | Keyboard |
| :--- | :--- | :--- |
| **Mulai Inspeksi** | Ketuk layar saat status *Idle* | Lepas tombol `SPACE` |
| **Mulai Menyelesaikan (Solve)** | Ketuk layar saat inspeksi berjalan | Lepas tombol `SPACE` |
| **Hentikan Timer** | Ketuk layar saat timer berjalan | Tekan tombol `SPACE` |
| **Batal / DNF Otomatis** | Diamkan waktu inspeksi melebihi 15 detik | - |

---

## 🤝 Lisensi (License)

Proyek ini dibuat untuk keperluan speedcubing open-source. Bebas digunakan, dimodifikasi, dan didistribusikan.

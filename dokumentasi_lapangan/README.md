# Dokumentasi Lapangan (Pertemuan 10)

Proyek Flutter untuk Praktikum Pemrograman Mobile (ST407) - Akses Kamera & Interaksi Layar Sentuh (mencakup Langkah Praktik Utama + Latihan 1–5).

## Cara Menggunakan
1. Buat proyek Flutter baru atau salin folder `lib/` dan `pubspec.yaml` ke proyek Flutter yang sudah ada (`flutter create dokumentasi_lapangan`).
2. Jalankan `flutter pub get`.
3. Tambahkan konfigurasi izin berikut:
   - **Android** (`android/app/src/main/AndroidManifest.xml`, di dalam `<manifest>` sebelum `<application>`):
     ```xml
     <uses-permission android:name="android.permission.CAMERA" />
     <uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
     ```
   - **iOS** (`ios/Runner/Info.plist`, di dalam `<dict>`):
     ```xml
     <key>NSCameraUsageDescription</key>
     <string>Aplikasi memerlukan akses kamera untuk mengambil foto dokumentasi lapangan.</string>
     <key>NSPhotoLibraryUsageDescription</key>
     <string>Aplikasi memerlukan akses galeri untuk memilih foto dokumentasi lapangan.</string>
     ```
4. Jalankan aplikasi di physical device atau emulator: `flutter run`.

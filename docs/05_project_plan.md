# Project Plan - CatPedia

## 1. Ringkasan

Dokumen ini berisi rencana pengerjaan project **CatPedia** berdasarkan silabus mata kuliah pengembangan aplikasi mobile Flutter.

CatPedia adalah aplikasi mobile berbasis Flutter untuk menampilkan informasi ras kucing dari public API, menampilkan fakta kucing, serta mengelola data kucing pribadi menggunakan SQLite.

Project ini dibuat secara bertahap mengikuti materi perkuliahan, mulai dari pengenalan Android, Flutter widget, layout, navigation, ListView, form, SQLite, REST API, CRUD, kamera, sampai security REST API.

Rencana ini dibuat agar proses pengerjaan project lebih terarah dan tidak melebar ke fitur yang terlalu kompleks.

---

## 2. Informasi Project

| Item                | Keterangan                  |
| ------------------- | --------------------------- |
| Nama Project        | CatPedia                    |
| Platform            | Android                     |
| Framework           | Flutter                     |
| Bahasa              | Dart                        |
| State Management    | GetX                        |
| Database Lokal      | SQLite                      |
| Public API Utama    | TheCatAPI                   |
| Public API Tambahan | CatFact Ninja / MeowFacts   |
| Arsitektur          | MVC sederhana               |
| Target Project      | Project mata kuliah Flutter |

---

## 3. Tujuan Project

Tujuan project ini adalah membuat aplikasi mobile sederhana yang dapat:

1. Menampilkan data ras kucing dari public API.
2. Menampilkan detail ras kucing.
3. Menampilkan fakta kucing sederhana.
4. Menyimpan data kucing ke SQLite.
5. Mengelola data kucing pribadi dengan CRUD.
6. Mengambil foto kucing menggunakan kamera.
7. Menggunakan GetX untuk navigasi dan state management.
8. Menggunakan form dengan validasi.
9. Menerapkan security REST API sederhana.

---

## 4. Scope Project

## 4.1 Scope Utama

Fitur yang akan dibuat:

1. Splash screen.
2. Login sederhana.
3. Register user (SQLite).
4. Home screen daftar ras kucing.
4. Search ras kucing.
5. Cat fact card.
6. Detail ras kucing.
7. My Cats.
8. Tambah data kucing pribadi.
9. Edit data kucing pribadi.
10. Hapus data kucing pribadi.
11. Kamera untuk foto kucing.
12. Profile sederhana.
13. Logout.
14. Error handling sederhana.

---

## 4.2 Di Luar Scope

Fitur berikut tidak dikerjakan pada tahap utama:

1. Register dengan backend/server (registrasi lokal via SQLite sudah diimplementasikan).
2. Login backend asli.
3. Firebase.
4. Push notification.
5. Reminder grooming otomatis.
6. Booking grooming online.
7. AI cat detection.
8. AI disease detection.
9. Upload foto ke server.
10. Maps lokasi grooming atau pet shop.
11. Payment.
12. Role admin dan user.
13. Clean Architecture.
14. Repository pattern.
15. Unit testing.

---

## 5. Struktur Folder Project

Struktur folder yang digunakan:

```text id="0qc2ag"
lib/
  main.dart

  model/
    cat_breed.dart
    my_cat.dart
    user.dart

  controller/
    auth_controller.dart
    cat_controller.dart
    my_cat_controller.dart

  screen/
    splash_screen.dart
    login_screen.dart
    register_screen.dart
    main_screen.dart
    home_screen.dart
    detail_screen.dart
    my_cats_screen.dart
    cat_form_screen.dart
    profile_screen.dart

  dataaccess/
    my_cat_dataaccess.dart
    user_dataaccess.dart

  provider/
    database_provider.dart

  utils/
    constants.dart
```

Catatan:

1. Tidak menggunakan folder `repository/`.
2. Tidak menggunakan folder `usecase/`.
3. Tidak menggunakan folder `services/`.
4. Tidak menggunakan arsitektur Clean Architecture.
5. Logic utama berada di controller.
6. CRUD SQLite berada di dataaccess.
7. Koneksi database berada di provider.
8. Konstanta aplikasi berada di utils.

---

## 6. Package yang Digunakan

Package yang digunakan:

```bash id="pm04bk"
flutter pub add get http sqflite path path_provider image_picker shared_preferences intl cached_network_image
```

Kegunaan package:

| Package                | Fungsi                            |
| ---------------------- | --------------------------------- |
| `get`                  | Navigation dan state management   |
| `http`                 | Mengambil data dari REST API      |
| `sqflite`              | Database SQLite                   |
| `path`                 | Mengatur path database SQLite     |
| `path_provider`        | Menentukan lokasi database SQLite |
| `image_picker`         | Mengambil foto kucing             |
| `shared_preferences`   | Menyimpan status login            |
| `intl`                 | Format tanggal                    |
| `cached_network_image` | Menampilkan gambar dari URL       |

---

## 7. Rencana Berdasarkan Sesi Perkuliahan

## Sesi 1 - Pengenalan Android dan Kontrak Perkuliahan

### Materi

Pengenalan Android, kontrak perkuliahan, dan gambaran project mobile.

### Implementasi Project

1. Menentukan ide project CatPedia.
2. Menentukan masalah yang ingin diselesaikan.
3. Menentukan fitur utama aplikasi.
4. Menentukan public API yang digunakan.
5. Membuat dokumen awal:
   - PRD
   - MVP
   - Features
   - API & Database
   - Project Plan

### Output

1. Ide project sudah jelas.
2. Scope project sudah ditentukan.
3. Dokumen project tersedia.
4. Public API sudah dipilih.

---

## Sesi 2 - Pengenalan Flutter dan Widget

### Materi

Pengenalan Flutter, struktur project Flutter, dan widget dasar.

### Implementasi Project

1. Inisialisasi project Flutter.
2. Menambahkan package yang dibutuhkan.
3. Membuat struktur folder.
4. Membuat file `main.dart`.
5. Membuat screen awal sederhana.
6. Membuat widget dasar seperti:
   - Text
   - Image
   - Icon
   - ElevatedButton
   - TextField

### Output

1. Project Flutter dapat dijalankan.
2. Struktur folder awal sudah tersedia.
3. Tampilan awal sederhana tersedia.

---

## Sesi 3 - Layout Widget

### Materi

Layout dasar Flutter menggunakan widget seperti Column, Row, Container, Padding, dan Card.

### Implementasi Project

1. Membuat UI Login Screen.
2. Membuat UI Home Screen awal.
3. Membuat Cat Breed Card sederhana.
4. Membuat Cat Fact Card sederhana.
5. Mengatur layout dengan:
   - Column
   - Row
   - Container
   - Padding
   - Card
   - SizedBox

### Output

1. Login Screen memiliki layout rapi.
2. Home Screen memiliki layout awal.
3. Cat Breed Card dapat ditampilkan secara statis.
4. Cat Fact Card dapat ditampilkan secara statis.

---

## Sesi 4 - Layout Desain Lanjutan

### Materi

Layout lebih lanjut dan perapian tampilan aplikasi.

### Implementasi Project

1. Membuat Detail Screen.
2. Membuat My Cats Screen.
3. Membuat Cat Form Screen.
4. Membuat Profile Screen.
5. Menambahkan tampilan:
   - Empty state
   - Loading state
   - Error state
   - Image placeholder
   - Form layout

### Output

1. Detail Screen tersedia.
2. My Cats Screen tersedia.
3. Cat Form Screen tersedia secara tampilan.
4. Profile Screen tersedia secara tampilan.

---

## Sesi 5 - Flutter Navigation

### Materi

Navigasi antar halaman di Flutter.

### Implementasi Project

1. Menggunakan GetX untuk navigasi.
2. Mengubah `MaterialApp` menjadi `GetMaterialApp`.
3. Implementasi navigasi:
   - Splash ke Login
   - Splash ke Home
   - Login ke Home
   - Home ke Detail
   - Home ke My Cats
   - Home ke Profile
   - My Cats ke Form
   - Form kembali ke My Cats
   - Profile logout ke Login

### Output

1. Navigasi antar halaman berjalan.
2. Aplikasi sudah memiliki alur halaman utama.

---

## Sesi 6 - ListView Flutter

### Materi

Menampilkan data menggunakan ListView.

### Implementasi Project

1. Membuat ListView ras kucing di Home Screen.
2. Membuat ListView My Cats.
3. Membuat Cat Breed Card reusable sederhana.
4. Membuat My Cat Card sederhana.
5. Menampilkan data dummy terlebih dahulu jika API belum siap.

### Output

1. Home Screen dapat menampilkan daftar ras kucing.
2. My Cats Screen dapat menampilkan daftar data kucing.
3. Card digunakan untuk list data.

---

## Sesi 7 - Flutter Form

### Materi

Form input, TextFormField, validator, dan GlobalKey FormState.

### Implementasi Project

1. Membuat form login.
2. Membuat form register user (name, username, password, konfirmasi password).
3. Membuat form tambah data kucing.
3. Membuat form edit data kucing.
4. Menambahkan validasi:
   - Nama kucing wajib diisi.
   - Ras kucing wajib diisi.
   - Username wajib diisi.
   - Password wajib diisi.

### Output

1. Login form memiliki validasi.
2. Form tambah kucing memiliki validasi.
3. Form edit kucing memiliki validasi.

---

## Sesi 8 - UTS

### Target UTS

Pada UTS, aplikasi minimal sudah memiliki:

1. Struktur project.
2. Login Screen.
3. Home Screen.
4. Detail Screen.
5. My Cats Screen.
6. Cat Form Screen.
7. Navigation.
8. ListView.
9. Form tambah/edit.
10. UI berjalan dengan data dummy atau data awal.

### Output

Aplikasi dapat didemonstrasikan secara UI dan alur navigation.

---

## Sesi 9 - Flutter SQLite

### Materi

Pengenalan SQLite di Flutter.

### Implementasi Project

1. Membuat `database_provider.dart`.
2. Membuat database `catpedia.db`.
3. Membuat table `my_cats`.
4. Membuat table `users` untuk akun pengguna (registrasi & login lokal).
5. Membuka koneksi database menggunakan `path_provider`.
5. Menyiapkan struktur `MyCat`.

### Output

1. Database SQLite berhasil dibuat.
2. Table `my_cats` tersedia.
3. Project siap melakukan CRUD lokal.

---

## Sesi 10 - Flutter SQLite CRUD

### Materi

Insert, read, update, dan delete data menggunakan SQLite.

### Implementasi Project

1. Membuat `my_cat_dataaccess.dart`.
2. Implementasi fungsi:
   - Insert cat
   - Get all cats
   - Get cat by id
   - Update cat
   - Delete cat

3. Menghubungkan CRUD SQLite ke MyCatController.
4. Menampilkan data SQLite di My Cats Screen.

### Output

1. Data kucing dapat disimpan.
2. Data kucing dapat ditampilkan.
3. Data kucing dapat diedit.
4. Data kucing dapat dihapus.

---

## Sesi 11 - Flutter REST API

### Materi

Mengambil data dari REST API.

### Implementasi Project

1. Membuat konfigurasi API di `constants.dart`.
2. Membuat model `CatBreed`.
3. Membuat fungsi API di `cat_controller.dart`.
4. Mengambil data ras kucing dari TheCatAPI.
5. Mengambil cat fact dari CatFact API.
6. Menampilkan data API di Home Screen.
7. Membuat loading state sederhana.
8. Membuat error handling sederhana.

### Output

1. Aplikasi dapat mengambil data ras kucing dari API.
2. Home Screen menampilkan data dari API.
3. Cat Fact Card menampilkan fakta kucing.
4. Search ras kucing mulai bisa digunakan.

---

## Sesi 12 - Flutter CRUD

### Materi

CRUD aplikasi secara lengkap.

### Implementasi Project

1. Menghubungkan data API ke SQLite.
2. Menambahkan fitur simpan ras kucing dari Detail Screen ke My Cats.
3. Menyempurnakan tambah data kucing manual.
4. Menyempurnakan edit data kucing.
5. Menyempurnakan hapus data kucing.
6. Menambahkan snackbar sukses dan gagal.

### Output

1. Data API dapat disimpan ke SQLite.
2. CRUD data kucing pribadi berjalan lengkap.
3. My Cats berjalan sebagai fitur utama lokal.

---

## Sesi 13 - Akses Camera

### Materi

Mengakses kamera dari aplikasi Flutter.

### Implementasi Project

1. Menambahkan fitur ambil foto di Cat Form Screen.
2. Menggunakan package `image_picker`.
3. Menampilkan preview foto.
4. Menyimpan path foto ke SQLite.
5. Menampilkan foto lokal di My Cats.

### Output

1. Pengguna dapat mengambil foto kucing.
2. Foto tampil di form.
3. Foto tersimpan sebagai path lokal.
4. Foto dapat ditampilkan kembali di My Cats.

---

## Sesi 14 - Security REST API

### Materi

Keamanan saat menggunakan REST API.

### Implementasi Project

1. Menyimpan base URL dan API key di `constants.dart`.
2. Tidak menulis API key langsung di screen.
3. Tidak menampilkan API key di UI.
4. Tidak print API key di console.
5. Membuat try-catch pada request API.
6. Menyimpan status login dengan SharedPreferences.
7. Menambahkan logout.
8. Menjelaskan batasan security pada project kuliah.

### Output

1. API key dikelola di satu tempat.
2. Request API lebih rapi.
3. Login/logout sederhana berjalan.
4. Aplikasi memiliki penjelasan security REST API sederhana.

---

## 8. Timeline Pengerjaan

| Tahap    | Fokus                   | Output                                |
| -------- | ----------------------- | ------------------------------------- |
| Tahap 1  | Dokumentasi dan setup   | PRD, MVP, struktur project            |
| Tahap 2  | UI dasar                | Login, Home, Detail, My Cats          |
| Tahap 3  | Navigation dan ListView | GetX navigation, list ras kucing      |
| Tahap 4  | Form                    | Login form, Cat form                  |
| Tahap 5  | SQLite                  | Database dan CRUD                     |
| Tahap 6  | REST API                | Data ras kucing dan cat fact dari API |
| Tahap 7  | Integrasi               | API ke SQLite, My Cats                |
| Tahap 8  | Kamera                  | Foto kucing                           |
| Tahap 9  | Security dan finalisasi | API key, logout, error handling       |
| Tahap 10 | Presentasi              | Demo dan laporan akhir                |

---

## 9. Prioritas Pengerjaan

## 9.1 Prioritas Wajib

Fitur yang harus selesai:

1. Login.
2. Home list ras kucing.
3. Cat fact card.
4. Detail ras kucing.
5. My Cats.
6. SQLite CRUD.
7. REST API.
8. Form tambah/edit.
9. Kamera.
10. Logout.

---

## 9.2 Prioritas Tambahan

Fitur yang dikerjakan jika waktu cukup:

1. Search ras kucing.
2. Pull to refresh.
3. Profile sederhana.
4. Empty state lebih rapi.
5. Placeholder image.
6. Filter ras kucing.

---

## 9.3 Tidak Dikerjakan

Fitur yang tidak dikerjakan:

1. Firebase.
2. Push notification.
3. AI detection.
4. Upload image.
5. Multi-role user.
6. Payment.
7. Maps.
8. Clean Architecture.
9. Repository pattern.
10. Reminder grooming otomatis.

---

## 10. Target UTS

Target saat UTS:

1. Project Flutter sudah berjalan.
2. Struktur folder sudah sesuai.
3. Login Screen sudah ada.
4. Home Screen sudah ada.
5. Detail Screen sudah ada.
6. My Cats Screen sudah ada.
7. Cat Form Screen sudah ada.
8. Navigation menggunakan GetX sudah berjalan.
9. ListView sudah ada.
10. Form tambah/edit sudah ada.
11. Data boleh masih dummy atau sebagian statis.

---

## 11. Target Final Project

Target final project:

1. Login dan logout berjalan.
2. Home menampilkan data ras kucing dari API.
3. Search ras kucing berjalan.
4. Cat fact card tampil.
5. Detail ras kucing berjalan.
6. Simpan ras kucing ke My Cats berjalan.
7. My Cats mengambil data dari SQLite.
8. Tambah data kucing pribadi berjalan.
9. Edit data kucing berjalan.
10. Hapus data kucing berjalan.
11. Kamera berjalan.
12. Data foto tersimpan sebagai path lokal.
13. API key dikelola di satu file.
14. Error handling sederhana tersedia.
15. Project dapat dipresentasikan dengan baik.

---

## 12. Testing Manual

Testing dilakukan secara manual.

Checklist testing:

| No  | Test Case                            | Status |
| --- | ------------------------------------ | ------ |
| 1   | Aplikasi dapat dibuka                | Belum  |
| 2   | Splash screen tampil                 | Belum  |
| 3   | Login dengan data benar berhasil     | Belum  |
| 4   | Login dengan data salah gagal        | Belum  |
| 5   | Home menampilkan data ras kucing     | Belum  |
| 6   | Cat fact card tampil                 | Belum  |
| 7   | Search ras kucing berjalan           | Belum  |
| 8   | Detail ras kucing tampil             | Belum  |
| 9   | Ras kucing dapat disimpan ke My Cats | Belum  |
| 10  | My Cats menampilkan data SQLite      | Belum  |
| 11  | Tambah data kucing pribadi berhasil  | Belum  |
| 12  | Edit data kucing berhasil            | Belum  |
| 13  | Hapus data kucing berhasil           | Belum  |
| 14  | Kamera dapat mengambil foto          | Belum  |
| 15  | Foto tampil di form                  | Belum  |
| 16  | Logout berhasil                      | Belum  |
| 17  | Aplikasi tidak crash saat API error  | Belum  |

---

## 13. Risiko Project

| Risiko                   | Dampak                    | Solusi                                                     |
| ------------------------ | ------------------------- | ---------------------------------------------------------- |
| API key belum disiapkan  | Request API bisa gagal    | Siapkan API key dan simpan di constants                    |
| API limit habis          | Data tidak tampil         | Tampilkan pesan error sederhana                            |
| API cat fact gagal       | Cat fact tidak tampil     | Gunakan teks default                                       |
| Internet mati            | Data API tidak tampil     | Tampilkan snackbar error                                   |
| Kamera tidak muncul      | Foto tidak bisa diambil   | Cek permission dan gunakan device jika emulator bermasalah |
| SQLite error             | Data tidak tersimpan      | Cek query dan struktur table                               |
| Project terlalu kompleks | Sulit selesai             | Tetap ikuti MVP                                            |
| UI belum rapi            | Presentasi kurang menarik | Rapikan setelah fitur utama selesai                        |

---

## 14. Strategi Presentasi

Saat presentasi, alur demo yang disarankan:

1. Jelaskan tujuan aplikasi.
2. Tunjukkan login.
3. Tunjukkan Home Screen.
4. Tunjukkan Cat Fact Card.
5. Cari ras kucing menggunakan search.
6. Buka detail ras kucing.
7. Simpan ras kucing ke My Cats.
8. Buka My Cats.
9. Tambah data kucing pribadi.
10. Ambil foto kucing.
11. Edit data kucing.
12. Hapus data kucing.
13. Logout.
14. Jelaskan penggunaan API, SQLite, GetX, kamera, dan SharedPreferences.

---

## 15. Kesimpulan

Project Plan ini menjadi panduan pengerjaan CatPedia dari awal sampai final. Rencana dibuat berdasarkan silabus perkuliahan agar setiap materi dapat diterapkan langsung dalam project.

Dengan mengikuti rencana ini, CatPedia dapat selesai secara bertahap, tetap sederhana, dan sesuai dengan kemampuan beginner-to-intermediate Flutter.

# PRD - CatPedia

## 1. Ringkasan Project

**CatPedia** adalah aplikasi mobile berbasis Flutter yang membantu pengguna mengenal berbagai ras kucing, melihat detail karakteristik kucing, membaca fakta kucing, serta mengelola data kucing pribadi secara lokal menggunakan SQLite.

Aplikasi ini dibuat sebagai project mata kuliah pengembangan aplikasi mobile menggunakan Flutter. Project disusun agar sesuai dengan materi perkuliahan, mulai dari widget, layout, navigation, ListView, form, SQLite, REST API, CRUD, akses kamera, hingga security REST API.

Project ini menggunakan pendekatan sederhana dan mudah dipahami, dengan arsitektur **MVC sederhana** menggunakan **GetX**.

---

## 2. Nama Aplikasi

**CatPedia**

---

## 3. Latar Belakang

Kucing merupakan salah satu hewan peliharaan yang populer. Banyak orang ingin memelihara kucing, tetapi belum mengetahui karakteristik ras kucing, kebutuhan perawatan, umur rata-rata, sifat, dan informasi dasar lainnya.

Selain itu, pemilik kucing sering membutuhkan catatan sederhana untuk menyimpan data kucing pribadi, seperti nama kucing, ras, umur, catatan grooming, dan foto kucing.

CatPedia dibuat untuk membantu pengguna mendapatkan informasi dasar tentang ras kucing dari public API dan menyimpan data kucing pribadi secara lokal menggunakan SQLite.

---

## 4. Tujuan Project

Tujuan dari project ini adalah:

1. Membuat aplikasi mobile Flutter yang menerapkan materi perkuliahan.
2. Menggunakan public API untuk menampilkan data ras kucing.
3. Menggunakan SQLite untuk menyimpan data kucing pribadi.
4. Membuat fitur CRUD sederhana untuk data kucing pengguna.
5. Menggunakan kamera untuk mengambil foto kucing.
6. Menggunakan GetX untuk navigasi dan state management sederhana.
7. Membuat aplikasi yang mudah digunakan dan tidak terlalu kompleks.
8. Menerapkan security REST API sederhana dengan menyimpan API key di satu file konfigurasi.

---

## 5. Target Pengguna

Target pengguna aplikasi ini adalah:

1. Mahasiswa yang sedang belajar Flutter.
2. Pemilik kucing.
3. Calon pemilik kucing yang ingin mengenal ras kucing.
4. Pengguna yang ingin menyimpan data kucing peliharaan.
5. Pengguna yang ingin mencatat grooming atau perawatan kucing secara sederhana.

---

## 6. Masalah yang Diselesaikan

CatPedia dibuat untuk menyelesaikan beberapa masalah berikut:

1. Pengguna belum mengetahui karakteristik ras kucing.
2. Pengguna ingin melihat informasi ras kucing secara visual.
3. Pengguna ingin menyimpan ras kucing ke My Cats.
4. Pengguna ingin mencatat data kucing pribadi.
5. Pengguna ingin menyimpan foto kucing.
6. Pengguna ingin mencatat grooming atau perawatan kucing secara sederhana.
7. Pengguna ingin mendapatkan fakta atau tips ringan tentang kucing.

---

## 7. Solusi yang Ditawarkan

Aplikasi menyediakan beberapa solusi:

1. Menampilkan daftar ras kucing dari public API.
2. Menyediakan halaman detail ras kucing.
3. Menampilkan gambar kucing dari API.
4. Menampilkan informasi seperti temperament, origin, life span, weight, dan description.
5. Menyimpan ras kucing atau data kucing ke dalam database lokal SQLite.
6. Menyediakan fitur tambah, edit, dan hapus data kucing pribadi.
7. Mengambil foto kucing menggunakan kamera.
8. Menampilkan cat fact atau tips sederhana dari public API.
9. Menyimpan status login sederhana menggunakan local storage.
10. Mengelola API key melalui file konfigurasi.

---

## 8. Platform

Aplikasi dibuat untuk platform:

- Android

---

## 9. Teknologi yang Digunakan

Teknologi dan package yang digunakan:

| Kebutuhan           | Teknologi / Package      |
| ------------------- | ------------------------ |
| Framework           | Flutter                  |
| Bahasa              | Dart                     |
| State Management    | GetX                     |
| Navigation          | GetX                     |
| REST API            | http                     |
| Local Database      | sqflite                  |
| Database Path       | path dan path_provider   |
| Camera / Gallery    | image_picker             |
| Local Storage       | shared_preferences       |
| Date Formatting     | intl                     |
| Network Image Cache | cached_network_image     |
| Public API Utama    | TheCatAPI                |
| Public API Tambahan | Cat Fact API / MeowFacts |

---

## 10. Arsitektur Project

Project menggunakan arsitektur **MVC sederhana**.

Struktur folder utama:

```text
lib/
  main.dart
  model/
  controller/
  screen/
  dataaccess/
  provider/
  utils/
```

Penjelasan folder:

| Folder        | Fungsi                                                              |
| ------------- | ------------------------------------------------------------------- |
| `model/`      | Berisi class data seperti `CatBreed` dan `MyCat`                    |
| `controller/` | Berisi logic aplikasi menggunakan `GetxController`                  |
| `screen/`     | Berisi tampilan halaman aplikasi                                    |
| `dataaccess/` | Berisi fungsi CRUD SQLite                                           |
| `provider/`   | Berisi `DatabaseProvider` singleton                                 |
| `utils/`      | Berisi konstanta seperti API key, base URL, warna, dan teks default |
| `main.dart`   | Entry point aplikasi                                                |

---

## 11. Batasan Project

Agar project tetap sederhana dan sesuai materi kuliah, aplikasi ini tidak menggunakan:

1. BLoC
2. Riverpod
3. Provider untuk state management
4. Clean Architecture
5. Repository pattern
6. Firebase
7. Machine learning
8. Push notification
9. Payment gateway
10. Code generation
11. Unit test atau widget test
12. Upload gambar ke server
13. Login backend asli
14. Multi-role user

Semua logic dibuat dengan pendekatan sederhana menggunakan GetX, SQLite, REST API, dan kamera.

Catatan autentikasi: aplikasi menggunakan tabel SQLite `users` untuk registrasi dan login lokal. Tidak ada kredensial statis maupun akun bawaan (seperti `admin`/`admin123`); pengguna harus register terlebih dahulu.

---

## 12. Fitur Utama

### 12.1 Login Sederhana

Pengguna dapat masuk ke aplikasi menggunakan form login sederhana.

Fitur login digunakan untuk menerapkan:

- Form
- Validator
- SharedPreferences
- Navigation menggunakan GetX

Login pada project ini tidak menggunakan backend asli. Autentikasi dilakukan secara lokal menggunakan tabel SQLite `users`: pengguna mendaftar lewat layar Register, lalu login memvalidasi `username` dan `password` terhadap data di tabel tersebut. Aplikasi tidak memiliki akun bawaan, sehingga pengguna harus register terlebih dahulu sebelum bisa login.

---

### 12.2 Home / Daftar Ras Kucing

Halaman home menampilkan daftar ras kucing dari public API.

Fitur pada halaman home:

1. Menampilkan list ras kucing.
2. Menggunakan ListView.
3. Menampilkan gambar kucing jika tersedia.
4. Menampilkan nama ras kucing.
5. Menampilkan asal ras kucing.
6. Menampilkan temperament singkat.
7. Menampilkan loading ketika data sedang diambil.
8. Menampilkan pesan error sederhana jika API gagal diakses.
9. Search ras kucing berdasarkan keyword.

---

### 12.3 Detail Ras Kucing

Halaman detail menampilkan informasi ras kucing yang dipilih.

Data yang ditampilkan:

1. Gambar kucing.
2. Nama ras kucing.
3. Asal ras.
4. Temperament.
5. Life span.
6. Weight.
7. Description.
8. Tombol simpan ke My Cats.

---

### 12.4 Cat Fact / Cat Tips

Aplikasi dapat menampilkan fakta atau tips sederhana tentang kucing.

Fitur ini dapat ditampilkan di:

1. Home Screen sebagai card kecil.
2. Detail Screen sebagai tambahan informasi.
3. Halaman terpisah jika diperlukan.

Untuk MVP, fitur ini cukup berupa satu card di Home Screen.

---

### 12.5 My Cats

My Cats adalah halaman untuk menampilkan data kucing yang disimpan oleh pengguna.

Data My Cats disimpan menggunakan SQLite.

Fitur:

1. Menampilkan daftar kucing yang disimpan.
2. Menambahkan data kucing pribadi.
3. Mengedit data kucing.
4. Menghapus data kucing.
5. Menampilkan foto kucing lokal jika tersedia.
6. Menampilkan catatan grooming sederhana.

---

### 12.6 Tambah Data Kucing Pribadi

Pengguna dapat menambahkan kucing pribadi melalui form.

Input form:

1. Nama kucing.
2. Ras kucing.
3. Umur.
4. Jenis kelamin.
5. Catatan grooming.
6. Catatan kesehatan/perawatan.
7. Foto kucing.

---

### 12.7 Edit Data Kucing Pribadi

Pengguna dapat mengedit data kucing yang sudah tersimpan di SQLite.

Data yang dapat diedit:

1. Nama kucing.
2. Ras kucing.
3. Umur.
4. Jenis kelamin.
5. Catatan grooming.
6. Catatan kesehatan/perawatan.
7. Foto kucing.

---

### 12.8 Hapus Data Kucing

Pengguna dapat menghapus data kucing dari My Cats.

Sebelum data dihapus, aplikasi menampilkan dialog konfirmasi sederhana menggunakan `Get.dialog()`.

---

### 12.9 Kamera

Aplikasi menyediakan fitur mengambil foto kucing menggunakan kamera.

Foto digunakan untuk data kucing pribadi di My Cats.

Package yang digunakan:

```text
image_picker
```

Data foto yang disimpan ke SQLite adalah path file lokal, bukan file gambar secara langsung.

---

### 12.10 Security REST API

Security REST API pada project ini dibuat sederhana dan sesuai kebutuhan pembelajaran.

Implementasi security:

1. API key TheCatAPI disimpan di file konfigurasi.
2. Tidak menulis API key langsung di banyak file.
3. Jika menggunakan token login sederhana, token atau status login disimpan menggunakan SharedPreferences.
4. Request API dibuat melalui controller.
5. Error API ditangani menggunakan try-catch sederhana.
6. API key tidak ditampilkan di UI.

---

## 13. Public API

Public API utama yang digunakan adalah:

```text
TheCatAPI
```

API ini digunakan untuk:

1. Mengambil daftar ras kucing.
2. Mengambil detail ras kucing.
3. Mengambil gambar kucing berdasarkan breed.

Public API tambahan yang dapat digunakan:

```text
Cat Fact API / MeowFacts
```

API tambahan ini digunakan untuk:

1. Menampilkan fakta kucing.
2. Menampilkan tips ringan tentang kucing.

---

## 14. Data yang Digunakan dari API

### 14.1 Data dari TheCatAPI

Data yang digunakan:

1. Breed ID
2. Breed name
3. Origin
4. Temperament
5. Life span
6. Weight
7. Description
8. Image URL

### 14.2 Data dari Cat Fact API

Data yang digunakan:

1. Fact text
2. Length, jika tersedia

---

## 15. Kebutuhan Fungsional

| Kode   | Kebutuhan                                               |
| ------ | ------------------------------------------------------- |
| FR-001 | Pengguna dapat login ke aplikasi                        |
| FR-002 | Pengguna dapat logout dari aplikasi                     |
| FR-003 | Aplikasi dapat menampilkan daftar ras kucing dari API   |
| FR-004 | Pengguna dapat mencari ras kucing                       |
| FR-005 | Pengguna dapat melihat detail ras kucing                |
| FR-006 | Pengguna dapat menyimpan ras kucing ke My Cats          |
| FR-007 | Aplikasi dapat menampilkan data My Cats dari SQLite     |
| FR-008 | Pengguna dapat menambah data kucing pribadi             |
| FR-009 | Pengguna dapat mengedit data kucing pribadi             |
| FR-010 | Pengguna dapat menghapus data kucing pribadi            |
| FR-011 | Pengguna dapat mengambil foto kucing menggunakan kamera |
| FR-012 | Aplikasi dapat menyimpan path foto kucing ke SQLite     |
| FR-013 | Aplikasi dapat menyimpan status login secara lokal      |
| FR-014 | Aplikasi dapat menampilkan cat fact atau cat tips       |
| FR-015 | Aplikasi dapat menangani loading dan error sederhana    |
| FR-016 | Pengguna dapat registrasi akun baru (SQLite)            |

---

## 16. Kebutuhan Non-Fungsional

| Kode    | Kebutuhan                                                          |
| ------- | ------------------------------------------------------------------ |
| NFR-001 | Aplikasi mudah digunakan                                           |
| NFR-002 | UI sederhana dan rapi                                              |
| NFR-003 | Project mudah dipahami oleh mahasiswa                              |
| NFR-004 | Tidak menggunakan arsitektur yang terlalu kompleks                 |
| NFR-005 | Data My Cats tetap tersedia walaupun aplikasi ditutup              |
| NFR-006 | Aplikasi dapat berjalan di Android emulator atau perangkat Android |
| NFR-007 | Struktur folder mengikuti MVC sederhana                            |
| NFR-008 | Code menggunakan GetX sesuai materi kuliah                         |
| NFR-009 | API key dikelola di satu file konfigurasi                          |
| NFR-010 | Aplikasi tidak crash ketika API gagal                              |

---

## 17. User Flow Utama

```text
Splash Screen
    ↓
Login Screen
    ↓
Main Screen (tab Home)
    ↓
Cat Breed Detail Screen
    ↓
Save to My Cats
    ↓
My Cats Screen
    ↓
Add / Edit / Delete Cat
```

---

## 18. Daftar Screen

| Screen                  | Fungsi                                    |
| ----------------------- | ----------------------------------------- |
| Splash Screen           | Mengecek status login                     |
| Login Screen            | Form login pengguna                       |
| Register Screen         | Form registrasi user (SQLite)             |
| Main Screen             | Container bottom-nav: Home, My Cats, Profile |
| Home Screen             | Menampilkan daftar ras kucing dari API    |
| Cat Breed Detail Screen | Menampilkan detail ras kucing             |
| My Cats Screen          | Menampilkan data kucing yang disimpan     |
| Cat Form Screen         | Menambah dan mengedit data kucing pribadi |
| Profile Screen          | Menampilkan info user dan tombol logout   |
| State Components        | Empty state dan error state               |

---

## 19. Ruang Lingkup Project

### Termasuk dalam project:

1. Flutter UI.
2. Navigation menggunakan GetX.
3. ListView ras kucing.
4. Form tambah dan edit data.
5. REST API untuk mengambil data ras kucing.
6. REST API untuk cat facts.
7. SQLite untuk menyimpan My Cats.
8. CRUD SQLite.
9. Akses kamera.
10. Login sederhana.
11. Profile sederhana.
12. Security API key sederhana.

### Tidak termasuk dalam project:

1. Push notification.
2. Reminder grooming otomatis.
3. Firebase.
4. Machine learning cat detection.
5. Upload gambar ke server.
6. Multi-user dengan backend asli.
7. Role admin dan user.
8. Payment.
9. Maps lokasi grooming.
10. Chatbot.
11. Booking grooming online.

---

## 20. Kriteria Keberhasilan

Project dianggap berhasil jika:

1. Aplikasi dapat dijalankan di Android.
2. Pengguna dapat login dan logout.
3. Aplikasi dapat mengambil data ras kucing dari API.
4. Aplikasi dapat menampilkan list ras kucing.
5. Aplikasi dapat menampilkan detail ras kucing.
6. Aplikasi dapat menampilkan cat fact atau cat tips.
7. Pengguna dapat menyimpan ras kucing ke My Cats.
8. Data My Cats tersimpan di SQLite.
9. Pengguna dapat melakukan tambah, edit, dan hapus data kucing.
10. Pengguna dapat mengambil foto kucing.
11. Project menggunakan GetX.
12. Struktur folder tetap sederhana.
13. Aplikasi sesuai dengan materi perkuliahan.
14. API key dikelola di satu file konfigurasi.

---

## 21. Risiko dan Solusi

| Risiko                           | Solusi                                                                                         |
| -------------------------------- | ---------------------------------------------------------------------------------------------- |
| API key TheCatAPI belum tersedia | Gunakan endpoint yang tidak membutuhkan key jika memungkinkan atau siapkan key terlebih dahulu |
| API limit habis                  | Tampilkan pesan error sederhana                                                                |
| Gambar dari API kosong           | Tampilkan placeholder image                                                                    |
| SQLite error                     | Gunakan try-catch sederhana                                                                    |
| Kamera tidak bisa dibuka         | Tampilkan snackbar error                                                                       |
| Login belum memakai backend      | Gunakan login lokal untuk MVP                                                                  |
| API key terlihat di project      | Simpan di satu file konfigurasi saja                                                           |
| Project terlalu kompleks         | Hindari library dan arsitektur tambahan                                                        |
| Cat fact API gagal               | Fitur cat fact boleh menampilkan teks default                                                  |

---

## 22. Kesimpulan

CatPedia adalah project Flutter yang sesuai untuk mata kuliah pengembangan aplikasi mobile. Project ini dapat mencakup materi widget, layout, navigation, ListView, form, SQLite, REST API, CRUD, kamera, dan security REST API.

Aplikasi ini dibuat dengan pendekatan sederhana menggunakan GetX dan MVC sederhana agar mudah dipahami, mudah dikembangkan, dan sesuai dengan pembelajaran di kelas.

Project ini juga lebih visual karena menggunakan data dan gambar kucing dari public API, sehingga cocok untuk dipresentasikan sebagai aplikasi mobile ensiklopedia ras kucing.

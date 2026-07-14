# MVP - CatPedia

## 1. Ringkasan MVP

MVP atau **Minimum Viable Product** adalah versi paling sederhana dari **CatPedia** yang tetap bisa digunakan dan didemonstrasikan.

Pada versi MVP, aplikasi tidak harus memiliki semua fitur lanjutan. Fokus utama MVP adalah memastikan fitur inti berjalan dengan baik, yaitu:

1. Login sederhana.
2. Menampilkan daftar ras kucing dari public API.
3. Menampilkan detail ras kucing.
4. Menampilkan cat fact atau fakta kucing sederhana.
5. Menyimpan data kucing ke database lokal SQLite.
6. Mengelola data kucing pribadi dengan CRUD.
7. Mengambil foto kucing menggunakan kamera.
8. Logout.

MVP ini dibuat agar project dapat selesai sesuai materi perkuliahan dan tidak terlalu kompleks.

---

## 2. Tujuan MVP

Tujuan MVP CatPedia adalah:

1. Membuat aplikasi Flutter yang dapat berjalan di Android.
2. Mengimplementasikan GetX untuk navigasi dan state management sederhana.
3. Mengambil data ras kucing dari public API.
4. Menampilkan data menggunakan ListView.
5. Membuat form tambah dan edit data kucing.
6. Menyimpan data lokal menggunakan SQLite.
7. Menggunakan kamera untuk mengambil foto kucing.
8. Menyimpan status login menggunakan SharedPreferences.
9. Menunjukkan penerapan materi perkuliahan secara lengkap.

---

## 3. Scope MVP

### 3.1 Termasuk dalam MVP

Fitur yang wajib ada dalam MVP:

1. Splash screen.
2. Login screen.
3. Register screen (registrasi user via SQLite).
4. Home screen berisi daftar ras kucing.
4. Search ras kucing.
5. Detail ras kucing.
6. Cat fact card.
7. Simpan ras kucing ke My Cats.
8. My Cats screen.
9. Tambah data kucing pribadi.
10. Edit data kucing pribadi.
11. Hapus data kucing pribadi.
12. Ambil foto kucing.
13. Logout.
14. Loading sederhana.
15. Error message sederhana menggunakan snackbar.

### 3.2 Tidak Termasuk dalam MVP

Fitur berikut tidak wajib dibuat pada versi MVP:

1. Register dengan backend/server (registrasi lokal via SQLite sudah diimplementasikan).
2. Backend login asli.
3. Role admin dan user.
4. Push notification.
5. Reminder grooming otomatis.
6. Booking grooming online.
7. Firebase.
8. Upload gambar ke server.
9. Deteksi ras kucing menggunakan AI.
10. Deteksi penyakit kucing menggunakan AI.
11. Google Maps lokasi pet shop/grooming.
12. Kalender perawatan kucing.
13. Dark mode.
14. Multi-language.
15. Unit test.
16. Clean Architecture.
17. Repository pattern.

---

## 4. Fitur MVP

## 4.1 Splash Screen

### Deskripsi

Splash screen adalah halaman awal aplikasi. Halaman ini digunakan untuk mengecek apakah pengguna sudah login atau belum.

### Alur

1. Aplikasi dibuka.
2. Splash screen tampil selama beberapa detik.
3. Aplikasi mengecek status login dari SharedPreferences.
4. Jika sudah login, pengguna diarahkan ke Home Screen.
5. Jika belum login, pengguna diarahkan ke Login Screen.

### Output

Pengguna diarahkan ke halaman yang sesuai berdasarkan status login.

---

## 4.2 Login Sederhana

### Deskripsi

Login digunakan agar aplikasi memiliki alur autentikasi dasar. Untuk MVP, login tidak menggunakan backend asli.

### Data Login

Login memvalidasi `username` dan `password` terhadap tabel SQLite `users`. Aplikasi tidak memiliki akun bawaan, sehingga pengguna harus register terlebih dahulu lewat layar Register.

```text
Register: name, username (min 4 karakter), password (min 6 karakter)
Login: username & password cocok dengan data di tabel users
```

### Validasi

1. Username tidak boleh kosong.
2. Password tidak boleh kosong.
3. Username dan password harus sesuai dengan data login sederhana.

### Jika Login Berhasil

1. Status login disimpan menggunakan SharedPreferences.
2. Pengguna diarahkan ke Home Screen.
3. Aplikasi menampilkan snackbar berhasil login.

### Jika Login Gagal

1. Aplikasi menampilkan snackbar error.
2. Pengguna tetap berada di Login Screen.

---

## 4.3 Home Screen / Daftar Ras Kucing

### Deskripsi

Home Screen adalah halaman utama aplikasi. Halaman ini menampilkan daftar ras kucing yang diambil dari public API.

### Fitur

1. Menampilkan daftar ras kucing.
2. Menampilkan gambar kucing jika tersedia.
3. Menampilkan nama ras kucing.
4. Menampilkan asal ras kucing.
5. Menampilkan temperament singkat.
6. Search ras kucing berdasarkan keyword.
7. Refresh data ras kucing.
8. Menampilkan cat fact sederhana.
9. Tombol menuju My Cats.
10. Tombol menuju Profile atau Logout.

### Komponen Flutter

1. Scaffold.
2. AppBar.
3. TextField untuk search.
4. ListView.
5. Card.
6. Image.
7. CachedNetworkImage.
8. CircularProgressIndicator.
9. Get.snackbar untuk pesan error.

### State GetX

State yang dibutuhkan:

```text
catBreeds
catFact
isLoading
keyword
```

---

## 4.4 Cat Fact Card

### Deskripsi

Cat Fact Card menampilkan fakta sederhana tentang kucing.

Fitur ini menggunakan public API tambahan seperti Cat Fact API atau MeowFacts.

### Fitur

1. Menampilkan satu fakta kucing.
2. Menampilkan tombol refresh fact jika dibutuhkan.
3. Jika API gagal, tampilkan teks default sederhana.

### Contoh Teks Default

```text
Cats are unique animals with different personalities.
```

### Output

Pengguna mendapatkan informasi ringan tentang kucing di Home Screen.

---

## 4.5 Detail Ras Kucing

### Deskripsi

Detail Ras Kucing menampilkan informasi lebih lengkap dari ras kucing yang dipilih pengguna.

### Data yang Ditampilkan

1. Gambar kucing.
2. Nama ras kucing.
3. Asal ras.
4. Temperament.
5. Life span.
6. Weight.
7. Description.
8. Tombol simpan ke My Cats.

### Fitur

1. Menampilkan data detail ras kucing.
2. Menyimpan data ras kucing ke SQLite.
3. Menampilkan snackbar jika berhasil disimpan.
4. Menampilkan placeholder jika gambar tidak tersedia.

### Output

Ras kucing yang dipilih dapat disimpan ke My Cats.

---

## 4.6 My Cats Screen

### Deskripsi

My Cats adalah halaman yang menampilkan data kucing milik pengguna. Data pada halaman ini berasal dari database SQLite.

### Fitur

1. Menampilkan list kucing dari SQLite.
2. Menampilkan gambar dari API atau foto lokal.
3. Menampilkan nama kucing atau nama ras.
4. Menampilkan ras kucing.
5. Menampilkan umur.
6. Menampilkan gender.
7. Menampilkan catatan grooming singkat.
8. Tombol tambah data kucing pribadi.
9. Tombol edit data kucing.
10. Tombol hapus data kucing.

### Kondisi Kosong

Jika belum ada data kucing, tampilkan teks:

```text
Belum ada data kucing di My Cats.
```

---

## 4.7 Tambah Data Kucing Pribadi

### Deskripsi

Pengguna dapat menambahkan data kucing pribadi secara manual.

### Input Form

1. Nama kucing.
2. Ras kucing.
3. Umur.
4. Jenis kelamin.
5. Catatan grooming.
6. Catatan kesehatan/perawatan.
7. Foto kucing.

### Validasi Form

1. Nama kucing wajib diisi.
2. Ras kucing wajib diisi.
3. Umur boleh kosong.
4. Jenis kelamin boleh kosong.
5. Catatan grooming boleh kosong.
6. Catatan kesehatan/perawatan boleh kosong.
7. Foto boleh kosong.

### Output

Data kucing tersimpan ke SQLite dan muncul di My Cats.

---

## 4.8 Edit Data Kucing Pribadi

### Deskripsi

Pengguna dapat mengubah data kucing yang sudah tersimpan.

### Data yang Bisa Diedit

1. Nama kucing.
2. Ras kucing.
3. Umur.
4. Jenis kelamin.
5. Catatan grooming.
6. Catatan kesehatan/perawatan.
7. Foto kucing.

### Output

Data lama di SQLite diperbarui dengan data baru.

---

## 4.9 Hapus Data Kucing

### Deskripsi

Pengguna dapat menghapus data kucing dari My Cats.

### Alur

1. Pengguna menekan tombol hapus.
2. Aplikasi menampilkan dialog konfirmasi.
3. Jika pengguna memilih batal, data tidak dihapus.
4. Jika pengguna memilih hapus, data dihapus dari SQLite.
5. List My Cats diperbarui.

### Dialog

```text
Apakah kamu yakin ingin menghapus data kucing ini?
```

---

## 4.10 Kamera

### Deskripsi

Fitur kamera digunakan untuk mengambil foto kucing pribadi.

### Implementasi

Package yang digunakan:

```text
image_picker
```

### Alur

1. Pengguna membuka form tambah atau edit data kucing.
2. Pengguna menekan tombol ambil foto.
3. Kamera terbuka.
4. Pengguna mengambil foto.
5. Path foto disimpan ke dalam form.
6. Saat data disimpan, path foto disimpan ke SQLite.

### Catatan

Aplikasi tidak perlu upload foto ke server pada versi MVP.

---

## 4.11 Logout

### Deskripsi

Logout digunakan untuk keluar dari aplikasi.

### Alur

1. Pengguna menekan tombol logout.
2. Status login di SharedPreferences dihapus atau diubah menjadi false.
3. Pengguna diarahkan kembali ke Login Screen.

---

## 5. Data yang Dibutuhkan

## 5.1 Data dari TheCatAPI

Data minimal dari API:

| Field           | Keterangan             |
| --------------- | ---------------------- |
| `id`            | ID ras kucing dari API |
| `name`          | Nama ras kucing        |
| `origin`        | Asal ras kucing        |
| `temperament`   | Karakteristik ras      |
| `life_span`     | Umur rata-rata         |
| `weight.metric` | Berat rata-rata        |
| `description`   | Deskripsi ras          |
| `image.url`     | Gambar ras kucing      |

---

## 5.2 Data dari Cat Fact API

Data minimal:

| Field              | Keterangan                 |
| ------------------ | -------------------------- |
| `fact` atau `data` | Fakta tentang kucing       |
| `length`           | Panjang teks jika tersedia |

---

## 5.3 Data SQLite

Data minimal yang disimpan di SQLite:

| Field              | Keterangan                                      |
| ------------------ | ----------------------------------------------- |
| `id`               | ID lokal SQLite                                 |
| `breed_id`         | ID ras dari API, boleh kosong untuk data manual |
| `name`             | Nama kucing                                     |
| `breed_name`       | Nama ras kucing                                 |
| `origin`           | Asal ras                                        |
| `temperament`      | Karakteristik                                   |
| `image_url`        | URL gambar dari API                             |
| `local_image_path` | Path foto lokal dari kamera                     |
| `age`              | Umur kucing                                     |
| `gender`           | Jenis kelamin                                   |
| `grooming_note`    | Catatan grooming                                |
| `care_note`        | Catatan perawatan/kesehatan                     |
| `created_at`       | Tanggal data dibuat                             |

---

## 6. Package yang Digunakan

Package yang digunakan dalam MVP:

```text
get
http
sqflite
path
path_provider
image_picker
shared_preferences
intl
cached_network_image
```

Keterangan:

| Package                | Fungsi                                |
| ---------------------- | ------------------------------------- |
| `get`                  | Navigation dan state management       |
| `http`                 | Mengambil data dari public API        |
| `sqflite`              | Database SQLite                       |
| `path`                 | Mengatur path database                |
| `path_provider`        | Menentukan lokasi database            |
| `image_picker`         | Mengakses kamera                      |
| `shared_preferences`   | Menyimpan status login                |
| `intl`                 | Format tanggal                        |
| `cached_network_image` | Menampilkan dan cache gambar dari URL |

---

## 7. Struktur Folder MVP

Struktur folder mengikuti MVC sederhana:

```text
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

---

## 8. Alur Navigasi MVP

```text
Splash Screen
    ├── jika sudah login → Home Screen
    └── jika belum login → Login Screen

Login Screen
    └── login berhasil → Home Screen

Home Screen
    ├── pilih ras kucing → Detail Screen
    ├── buka My Cats → My Cats Screen
    └── logout/profile → Profile Screen

Detail Screen
    └── simpan ras kucing → My Cats

My Cats Screen
    ├── tambah kucing → Cat Form Screen
    ├── edit kucing → Cat Form Screen
    └── hapus kucing → Dialog Konfirmasi
```

---

## 9. Prioritas Pengerjaan

Urutan pengerjaan MVP:

1. Setup package.
2. Buat struktur folder.
3. Buat model.
4. Buat screen login dan home sederhana.
5. Buat navigation GetX.
6. Integrasi API daftar ras kucing.
7. Buat detail ras kucing.
8. Integrasi cat fact API.
9. Setup SQLite.
10. Buat CRUD My Cats.
11. Buat form tambah dan edit data kucing.
12. Tambahkan kamera.
13. Tambahkan logout.
14. Rapikan UI.
15. Testing manual.

---

## 10. Kriteria Selesai MVP

MVP dianggap selesai jika:

1. Aplikasi dapat dibuka tanpa error.
2. Splash screen dapat mengecek status login.
3. Login sederhana berjalan.
4. Home menampilkan list ras kucing dari API.
5. Search ras kucing berjalan.
6. Cat fact card tampil.
7. Detail ras kucing tampil.
8. Ras kucing dapat disimpan ke SQLite.
9. My Cats menampilkan data dari SQLite.
10. Pengguna dapat menambah data kucing manual.
11. Pengguna dapat mengedit data kucing.
12. Pengguna dapat menghapus data kucing.
13. Kamera dapat mengambil foto.
14. Logout berjalan.
15. Project menggunakan GetX.
16. Struktur folder mengikuti MVC sederhana.

---

## 11. Hal yang Ditunda Setelah MVP

Fitur yang bisa dibuat setelah MVP selesai:

1. Register dengan backend/server (registrasi lokal via SQLite sudah ada).
2. Reminder grooming.
3. Jadwal vaksin.
4. Penyimpanan API key yang lebih aman.
5. Halaman profile yang lebih lengkap.
6. Filter ras kucing berdasarkan origin atau temperament.
7. Favorit terpisah dari My Cats.
8. Upload foto ke server.
9. Statistik jumlah kucing.
10. Dark mode.
11. Maps lokasi grooming atau pet shop.

---

## 12. Kesimpulan

MVP CatPedia berfokus pada fitur inti yang cukup untuk memenuhi kebutuhan project mata kuliah Flutter. Dengan fitur login, REST API, ListView, detail, cat fact, SQLite CRUD, form, kamera, dan logout, aplikasi sudah mencakup sebagian besar materi dalam silabus.

MVP ini sengaja dibuat sederhana agar mudah dikerjakan, mudah dijelaskan saat presentasi, dan tetap sesuai dengan batasan project kuliah.

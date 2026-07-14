# Features - CatPedia

## 1. Ringkasan

Dokumen ini berisi daftar fitur **CatPedia** secara lebih detail. Fitur disusun berdasarkan kebutuhan aplikasi, materi perkuliahan, dan batasan project agar tetap sederhana.

CatPedia adalah aplikasi Flutter untuk menampilkan informasi ras kucing dari public API, menampilkan fakta kucing, serta mengelola data kucing pribadi menggunakan SQLite.

Project menggunakan:

- Flutter
- GetX
- REST API
- SQLite
- Camera
- SharedPreferences

Struktur project mengikuti MVC sederhana:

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

Fitur dalam dokumen ini dibagi menjadi:

1. Authentication
2. Splash Screen
3. Home / Cat Breed List
4. Search Cat Breed
5. Cat Fact Card
6. Cat Breed Detail
7. My Cats
8. Add Cat
9. Edit Cat
10. Delete Cat
11. Camera
12. Local Database
13. REST API
14. Security REST API
15. Error Handling
16. UI Components
17. Profile
18. Logout

---

## 2. Authentication

## 2.1 Login Sederhana

### Deskripsi

Login digunakan sebagai pintu masuk aplikasi. Pada versi awal, login dibuat sederhana tanpa backend.

### Input

| Field    | Tipe | Wajib | Keterangan        |
| -------- | ---- | ----- | ----------------- |
| Username | Text | Ya    | Username pengguna |
| Password | Text | Ya    | Password pengguna |

### Data Login Default

Login memvalidasi `username` dan `password` terhadap tabel SQLite `users`. Aplikasi tidak memiliki akun bawaan, sehingga pengguna harus register terlebih dahulu lewat layar Register.

### Validasi

1. Username tidak boleh kosong.
2. Password tidak boleh kosong.
3. Username dan password harus sesuai dengan data login default.

### Jika Berhasil

1. Simpan status login ke SharedPreferences.
2. Arahkan pengguna ke Home Screen.
3. Tampilkan pesan berhasil menggunakan `Get.snackbar()`.

### Jika Gagal

1. Tampilkan pesan error menggunakan `Get.snackbar()`.
2. Tetap di Login Screen.

### Registrasi User (Register)

Pengguna mendaftar akun baru yang disimpan di tabel SQLite `users`. Karena login tidak memakai kredensial statis, pengguna harus register terlebih dahulu.

| Field    | Tipe | Wajib | Keterangan           |
| -------- | ---- | ----- | -------------------- |
| Name     | Text | Ya    | Nama pengguna        |
| Username | Text | Ya    | Min 4 karakter, unik |
| Password | Text | Ya    | Min 6 karakter       |

1. Pengguna membuka layar Register dari Login.
2. Form divalidasi.
3. `AuthController.registerUser()` menyimpan ke tabel `users`.
4. Jika username sudah dipakai, tampilkan snackbar error.
5. Jika berhasil, kembali ke Login Screen.

---

## 2.2 Logout

### Deskripsi

Logout digunakan untuk keluar dari aplikasi.

### Alur

1. Pengguna menekan tombol logout.
2. Aplikasi menampilkan dialog konfirmasi.
3. Jika pengguna memilih logout, hapus status login.
4. Arahkan pengguna ke Login Screen.

### Output

Pengguna keluar dari aplikasi dan harus login kembali.

---

## 2.3 Main Screen (Bottom Navigation)

Setelah login, aplikasi menggunakan `MainScreen` sebagai container dengan `BottomNavigationBar` berisi tab Home, My Cats, dan Profile. Splash mengarahkan pengguna langsung ke `MainScreen` (tab Home) bila status login sudah aktif.

---

## 3. Splash Screen

### Deskripsi

Splash Screen adalah halaman awal untuk mengecek status login.

### Fitur

1. Menampilkan nama aplikasi.
2. Menampilkan logo sederhana bertema kucing.
3. Menampilkan teks loading sederhana.
4. Mengecek status login dari SharedPreferences.
5. Mengarahkan pengguna ke halaman yang sesuai.

### Alur

```text
Aplikasi dibuka
    ↓
Splash Screen
    ↓
Cek status login
    ↓
Jika login = true → Home Screen
Jika login = false → Login Screen
```

### Catatan

Splash screen tidak perlu animasi kompleks.

---

## 4. Home / Cat Breed List

### Deskripsi

Home Screen menampilkan daftar ras kucing dari public API.

### Fitur

1. Menampilkan daftar ras kucing.
2. Menampilkan gambar ras kucing jika tersedia.
3. Menampilkan nama ras kucing.
4. Menampilkan asal ras kucing.
5. Menampilkan temperament singkat.
6. Menampilkan loading ketika mengambil data.
7. Menampilkan pesan error jika gagal mengambil data.
8. Menyediakan search ras kucing.
9. Menampilkan Cat Fact Card.
10. Menyediakan tombol menuju My Cats.
11. Menyediakan tombol menuju Profile.

### Komponen UI

1. AppBar.
2. TextField search.
3. Cat Fact Card.
4. ListView.
5. Card ras kucing.
6. CachedNetworkImage.
7. CircularProgressIndicator.
8. BottomNavigationBar atau AppBar action sederhana.

### Data yang Ditampilkan

| Data        | Keterangan                                    |
| ----------- | --------------------------------------------- |
| Image       | Gambar ras kucing dari API                    |
| Name        | Nama ras kucing                               |
| Origin      | Asal ras kucing                               |
| Temperament | Karakteristik singkat                         |
| Life Span   | Umur rata-rata jika ingin ditampilkan singkat |

---

## 5. Search Cat Breed

### Deskripsi

Search digunakan untuk mencari ras kucing berdasarkan keyword.

### Input

| Field   | Tipe | Keterangan                        |
| ------- | ---- | --------------------------------- |
| Keyword | Text | Nama ras kucing yang ingin dicari |

### Alur

1. Pengguna mengetik keyword.
2. Pengguna menekan tombol search.
3. Controller menjalankan pencarian.
4. List ras kucing diperbarui berdasarkan hasil pencarian.

### Validasi

1. Jika keyword kosong, tampilkan semua ras kucing.
2. Jika hasil tidak ditemukan, tampilkan empty state.

### Catatan

Search tidak harus real-time. Untuk versi sederhana, search dijalankan ketika pengguna menekan tombol search.

---

## 6. Cat Fact Card

### Deskripsi

Cat Fact Card menampilkan fakta singkat tentang kucing dari public API tambahan.

Fitur ini membuat Home Screen lebih menarik tanpa menambah kompleksitas besar.

### Fitur

1. Menampilkan satu fakta kucing.
2. Menampilkan tombol refresh fact jika diperlukan.
3. Menampilkan loading kecil jika fact sedang diambil.
4. Menampilkan teks default jika API fact gagal.

### Sumber API

Dapat menggunakan salah satu:

```text
CatFact Ninja
MeowFacts
```

### Contoh Tampilan

```text
Did you know?
Cats sleep for around 12–16 hours a day.
```

### Catatan

Jika API cat fact gagal, aplikasi tidak perlu crash. Cukup tampilkan fakta default.

---

## 7. Cat Breed Detail

### Deskripsi

Cat Breed Detail menampilkan informasi lengkap dari ras kucing yang dipilih pengguna.

### Fitur

1. Menampilkan gambar kucing.
2. Menampilkan nama ras kucing.
3. Menampilkan asal ras.
4. Menampilkan temperament.
5. Menampilkan life span.
6. Menampilkan weight.
7. Menampilkan description.
8. Menyediakan tombol simpan ke My Cats.
9. Menampilkan snackbar ketika data berhasil disimpan.
10. Menampilkan placeholder jika gambar tidak tersedia.

### Data Detail

| Data        | Keterangan        |
| ----------- | ----------------- |
| Breed ID    | ID ras dari API   |
| Name        | Nama ras kucing   |
| Origin      | Asal ras kucing   |
| Temperament | Karakteristik     |
| Life Span   | Umur rata-rata    |
| Weight      | Berat rata-rata   |
| Description | Deskripsi ras     |
| Image URL   | Gambar ras kucing |

### Kondisi Data Kosong

Jika data tertentu tidak tersedia dari API, tampilkan teks default:

```text
Data tidak tersedia
```

---

## 8. My Cats

### Deskripsi

My Cats adalah halaman untuk menampilkan data kucing yang disimpan oleh pengguna. Data berasal dari SQLite.

Data di My Cats bisa berasal dari:

1. Ras kucing yang disimpan dari halaman detail.
2. Data kucing pribadi yang ditambahkan manual oleh pengguna.

### Fitur

1. Menampilkan data kucing yang tersimpan di SQLite.
2. Menampilkan nama kucing atau nama ras.
3. Menampilkan ras kucing.
4. Menampilkan foto dari API atau foto lokal.
5. Menampilkan umur.
6. Menampilkan jenis kelamin.
7. Menampilkan catatan grooming singkat.
8. Menyediakan tombol tambah kucing.
9. Menyediakan tombol edit kucing.
10. Menyediakan tombol hapus kucing.
11. Menampilkan pesan jika data kosong.

### Empty State

Jika belum ada data kucing:

```text
Belum ada data kucing di My Cats.
Tambahkan data kucing pertamamu.
```

### Prioritas Gambar

Urutan gambar yang digunakan:

1. Jika ada `local_image_path`, tampilkan foto lokal.
2. Jika tidak ada, tampilkan `image_url`.
3. Jika keduanya kosong, tampilkan placeholder.

---

## 9. Add Cat

### Deskripsi

Add Cat digunakan untuk menambahkan data kucing pribadi secara manual ke My Cats.

### Input Form

| Field         | Tipe                      | Wajib | Keterangan                  |
| ------------- | ------------------------- | ----- | --------------------------- |
| Cat Name      | Text                      | Ya    | Nama kucing                 |
| Breed Name    | Text                      | Ya    | Ras kucing                  |
| Age           | Text / Number             | Tidak | Umur kucing                 |
| Gender        | Text / Dropdown sederhana | Tidak | Jenis kelamin               |
| Grooming Note | Text                      | Tidak | Catatan grooming            |
| Care Note     | Text                      | Tidak | Catatan perawatan/kesehatan |
| Photo         | Image                     | Tidak | Foto kucing dari kamera     |

### Validasi

1. Cat Name wajib diisi.
2. Breed Name wajib diisi.
3. Age boleh kosong.
4. Gender boleh kosong.
5. Grooming Note boleh kosong.
6. Care Note boleh kosong.
7. Photo boleh kosong.

### Output

Data kucing masuk ke SQLite dan muncul di My Cats.

---

## 10. Edit Cat

### Deskripsi

Edit Cat digunakan untuk mengubah data kucing yang sudah tersimpan.

### Fitur

1. Menampilkan data lama di dalam form.
2. Pengguna dapat mengubah data.
3. Pengguna dapat mengganti foto kucing.
4. Data di SQLite diperbarui.
5. Setelah berhasil, pengguna kembali ke My Cats.

### Data yang Bisa Diedit

1. Nama kucing.
2. Ras kucing.
3. Umur.
4. Jenis kelamin.
5. Catatan grooming.
6. Catatan perawatan.
7. Foto kucing.

### Validasi

Validasi sama seperti Add Cat:

1. Cat Name wajib diisi.
2. Breed Name wajib diisi.

---

## 11. Delete Cat

### Deskripsi

Delete Cat digunakan untuk menghapus data kucing dari My Cats.

### Alur

1. Pengguna menekan tombol hapus.
2. Aplikasi menampilkan dialog konfirmasi.
3. Jika pengguna memilih batal, data tidak dihapus.
4. Jika pengguna memilih hapus, data dihapus dari SQLite.
5. List My Cats diperbarui.

### Dialog Konfirmasi

```text
Judul: Hapus Data Kucing
Pesan: Apakah kamu yakin ingin menghapus data kucing ini?
Tombol: Batal, Hapus
```

---

## 12. Camera

### Deskripsi

Camera digunakan untuk mengambil foto kucing pribadi.

### Package

```text
image_picker
```

### Fitur

1. Ambil foto dari kamera.
2. Menampilkan preview foto di form.
3. Menyimpan path foto ke SQLite.

### Catatan

Untuk MVP, foto tidak diupload ke server. Aplikasi hanya menyimpan path lokal gambar.

---

## 13. Local Database SQLite

### Deskripsi

SQLite digunakan untuk menyimpan data My Cats.

### Fungsi Database

1. Insert data kucing.
2. Select semua data kucing.
3. Select data kucing berdasarkan ID.
4. Update data kucing.
5. Delete data kucing.

### Table Utama

```text
my_cats
```

### Data yang Disimpan

| Field            | Tipe    | Keterangan                    |
| ---------------- | ------- | ----------------------------- |
| id               | INTEGER | Primary key lokal             |
| breed_id         | TEXT    | ID ras dari API, boleh kosong |
| cat_name         | TEXT    | Nama kucing                   |
| breed_name       | TEXT    | Nama ras kucing               |
| origin           | TEXT    | Asal ras                      |
| temperament      | TEXT    | Karakteristik ras             |
| image_url        | TEXT    | URL gambar API                |
| local_image_path | TEXT    | Path foto lokal               |
| age              | TEXT    | Umur kucing                   |
| gender           | TEXT    | Jenis kelamin                 |
| grooming_note    | TEXT    | Catatan grooming              |
| care_note        | TEXT    | Catatan perawatan             |
| created_at       | TEXT    | Tanggal data dibuat           |

---

### Tabel `users`

Selain `my_cats`, aplikasi menyimpan akun pengguna di tabel SQLite `users`.

| Field      | Tipe    | Keterangan                |
| ---------- | ------- | ------------------------- |
| id         | INTEGER | Primary key lokal         |
| name       | TEXT    | Nama pengguna             |
| username   | TEXT    | Username (unik)           |
| password   | TEXT    | Password                  |
| created_at | TEXT    | Tanggal akun dibuat       |

Fungsi `UserDataAccess`: `insertUser()`, `getUserByUsername()`, `loginUser()`, `isUsernameExists()`.

---

## 14. REST API

### Deskripsi

REST API digunakan untuk mengambil data ras kucing dan fakta kucing.

### API Utama

```text
TheCatAPI
```

### Endpoint Utama

| Fitur                    | Method | Endpoint                                 |
| ------------------------ | ------ | ---------------------------------------- |
| Daftar ras kucing        | GET    | `/v1/breeds`                             |
| Gambar berdasarkan breed | GET    | `/v1/images/search?breed_ids={breed_id}` |
| Gambar random            | GET    | `/v1/images/search?limit=10`             |

### API Tambahan

```text
CatFact Ninja atau MeowFacts
```

### Endpoint Cat Fact

| Fitur           | Method | Endpoint         |
| --------------- | ------ | ---------------- |
| Random cat fact | GET    | `/fact` atau `/` |

### Data dari API

1. Breed ID.
2. Breed name.
3. Origin.
4. Temperament.
5. Life span.
6. Weight.
7. Description.
8. Image URL.
9. Cat fact text.

### Error API

Jika API gagal diakses:

1. Tampilkan snackbar error.
2. Jangan crash.
3. Jika data list kosong, tampilkan empty state.
4. Untuk cat fact, tampilkan teks default.

---

## 15. Security REST API

### Deskripsi

Security REST API dibuat sederhana sesuai kebutuhan project kuliah.

### Implementasi

1. API key disimpan di satu file, misalnya:

```text
lib/utils/constants.dart
```

2. API key tidak ditulis berulang di banyak file.
3. Jika ada token login sederhana, simpan status login di SharedPreferences.
4. Request API dilakukan dari controller.
5. Jangan tampilkan API key di UI.
6. Jangan print API key di console.
7. Request API dibungkus dengan try-catch.

### Catatan

Untuk project kuliah, API key tetap bisa terlihat di source code. Namun minimal API key dikelola dengan rapi di satu tempat agar lebih mudah dijelaskan pada sesi Security REST API.

---

## 16. Error Handling

### Deskripsi

Error handling dibuat sederhana agar mudah dipahami.

### Jenis Error

| Error          | Solusi                 |
| -------------- | ---------------------- |
| API gagal      | Tampilkan snackbar     |
| Data kosong    | Tampilkan empty state  |
| Gambar kosong  | Tampilkan placeholder  |
| SQLite error   | Tampilkan snackbar     |
| Kamera gagal   | Tampilkan snackbar     |
| Form kosong    | Tampilkan validator    |
| Cat fact gagal | Tampilkan teks default |

### Contoh Pesan

```text
Gagal mengambil data ras kucing
Data ras kucing tidak ditemukan
Nama kucing wajib diisi
Ras kucing wajib diisi
Foto gagal diambil
Data berhasil disimpan
```

---

## 17. UI Components

### Komponen yang Dibutuhkan

1. Cat Breed Card.
2. Cat Fact Card.
3. Loading Widget.
4. Empty State Widget.
5. Error State Widget.
6. Form Input.
7. Image Placeholder.
8. Confirmation Dialog.

### Cat Breed Card

Cat Breed Card digunakan di Home.

Isi Cat Breed Card:

1. Gambar kucing.
2. Nama ras kucing.
3. Asal ras.
4. Temperament singkat.
5. Life span jika diperlukan.

### My Cat Card

My Cat Card digunakan di My Cats.

Isi My Cat Card:

1. Foto kucing.
2. Nama kucing.
3. Ras kucing.
4. Umur.
5. Jenis kelamin.
6. Grooming note singkat.
7. Tombol edit.
8. Tombol delete.

---

## 18. Profile

### Deskripsi

Profile Screen digunakan untuk menampilkan informasi user sederhana dan tombol logout.

### Data yang Ditampilkan

1. Username: dari `currentUsername` (dinamis, hasil register/login)
2. Subtitle: `CatPedia User`
3. Saved Cats count
4. App Version: `1.0.0`
5. Logout button

### Catatan

Profile tidak perlu fitur edit profile.

---

## 19. State Management GetX

### Controller yang Digunakan

| Controller      | Fungsi                                              |
| --------------- | --------------------------------------------------- |
| AuthController  | Login, logout, cek status login                     |
| CatController   | Ambil data API ras kucing, search, detail, cat fact |
| MyCatController | CRUD SQLite dan kamera                              |

### Contoh State

```text
isLoading
catBreeds
selectedCatBreed
catFact
myCats
imagePath
```

### Aturan

1. Gunakan `GetxController`.
2. Gunakan `.obs` untuk state.
3. Gunakan `Obx()` di UI.
4. Gunakan `Get.to()` untuk navigasi.
5. Gunakan `Get.back()` untuk kembali.
6. Gunakan `Get.offAll()` untuk login/logout.
7. Gunakan `Get.snackbar()` untuk notifikasi.
8. Gunakan `Get.dialog()` untuk konfirmasi.

---

## 20. Mapping Fitur ke Materi Kuliah

| Materi                        | Implementasi                            |
| ----------------------------- | --------------------------------------- |
| Pengenalan Flutter dan Widget | Text, Image, Button, Card               |
| Layout Widget                 | Column, Row, Container, ListView        |
| Layout Desain Lanjutan        | Card layout, form layout, detail layout |
| Flutter Navigation            | Get.to, Get.back, Get.offAll            |
| ListView Flutter              | Daftar ras kucing                       |
| Flutter Form                  | Login, tambah kucing, edit kucing       |
| Flutter SQLite                | My Cats local database                  |
| Flutter SQLite CRUD           | Insert, read, update, delete kucing     |
| Flutter REST API              | Ambil data ras kucing dan cat fact      |
| Flutter CRUD                  | CRUD data kucing pribadi                |
| Akses Camera                  | Foto kucing                             |
| Security REST API             | API key, status login, try-catch        |

---

## 21. Prioritas Fitur

### Prioritas 1 - Wajib Selesai

1. Login.
2. Home list ras kucing.
3. Detail ras kucing.
4. Cat fact card.
5. My Cats SQLite.
6. Tambah data kucing.
7. Edit data kucing.
8. Hapus data kucing.
9. Kamera.
10. Logout.

### Prioritas 2 - Jika Ada Waktu

1. Search ras kucing.
2. Pull to refresh.
3. Profile sederhana.
4. Empty state lebih rapi.
5. Placeholder image.
6. Filter ras berdasarkan origin atau temperament.

### Prioritas 3 - Tidak Wajib

1. Reminder grooming.
2. Register dengan backend (registrasi lokal sudah ada).
3. Upload foto.
4. AI cat detection.
5. Firebase.
6. Maps lokasi grooming.

---

## 22. Kesimpulan

Fitur CatPedia dibuat untuk memenuhi kebutuhan project mata kuliah Flutter tanpa membuat aplikasi terlalu kompleks. Fitur utama berfokus pada penggunaan GetX, REST API, ListView, Form, SQLite CRUD, kamera, SharedPreferences, dan security REST API sederhana.

Dengan fitur yang ada di dokumen ini, project sudah cukup kuat untuk dipresentasikan sebagai aplikasi mobile berbasis Flutter bertema ensiklopedia kucing dan manajemen data kucing pribadi.

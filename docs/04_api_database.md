# API & Database - CatPedia

## 1. Ringkasan

Dokumen ini menjelaskan rancangan penggunaan REST API dan database lokal SQLite pada **CatPedia**.

Aplikasi menggunakan dua sumber data utama:

1. **Public API**
   Digunakan untuk mengambil daftar ras kucing, gambar kucing, detail ras kucing, dan fakta kucing.

2. **SQLite Local Database**
   Digunakan untuk menyimpan data kucing pengguna pada fitur My Cats.

Project ini dibuat sederhana sesuai kebutuhan mata kuliah Flutter. Struktur project mengikuti MVC sederhana:

```text
lib/
  model/
  controller/
  screen/
  dataaccess/
  provider/
  utils/
```

---

## 2. Public API

## 2.1 API Utama

Public API utama yang digunakan:

```text
TheCatAPI
```

Base URL:

```text
https://api.thecatapi.com
```

API ini digunakan untuk mengambil data ras kucing seperti nama ras, asal ras, temperament, life span, weight, description, dan gambar kucing.

---

## 2.2 API Tambahan

Public API tambahan yang digunakan:

```text
CatFact Ninja
```

Base URL:

```text
https://catfact.ninja
```

API ini digunakan untuk mengambil fakta kucing sederhana yang ditampilkan pada Home Screen.

Alternatif jika CatFact Ninja bermasalah:

```text
MeowFacts
```

Base URL:

```text
https://meowfacts.herokuapp.com
```

---

## 2.3 Local Auth (SQLite Users)

Selain public API, aplikasi menyimpan akun pengguna secara lokal di tabel SQLite `users`. Registrasi dan login dilakukan via `UserDataAccess` + `AuthController`, bukan dengan kredensial statis.

- `User` model: `id`, `name`, `username`, `password`, `createdAt`.
- `UserDataAccess`: `insertUser()`, `getUserByUsername()`, `loginUser()`, `isUsernameExists()`.

---

## 2.4 API Key

TheCatAPI dapat menggunakan API key untuk request yang lebih stabil.

API key disimpan di satu file agar mudah dikelola.

Rekomendasi file:

```text
lib/utils/constants.dart
```

Contoh isi:

```dart
const String catBaseUrl = "https://api.thecatapi.com";
const String catApiKey = "ISI_API_KEY_KAMU";

const String catFactBaseUrl = "https://catfact.ninja";
```

Catatan:

1. Jangan menulis API key berulang-ulang di banyak file.
2. Jangan menampilkan API key di halaman aplikasi.
3. Jangan print API key di console.
4. Untuk project kuliah, penyimpanan API key di constants masih cukup.
5. Jika request tidak membutuhkan API key, tetap simpan base URL di constants agar rapi.

---

## 3. Endpoint API

## 3.1 Get Cat Breed List

Endpoint ini digunakan untuk mengambil daftar ras kucing.

### Request

```text
GET /v1/breeds
```

### Full URL

```text
https://api.thecatapi.com/v1/breeds
```

### Fungsi di Aplikasi

Digunakan pada:

```text
Home Screen
```

### Data yang Diambil

1. ID ras kucing.
2. Nama ras kucing.
3. Asal ras.
4. Temperament.
5. Life span.
6. Weight.
7. Description.
8. Reference image ID jika tersedia.

---

## 3.2 Get Cat Image by Breed

Endpoint ini digunakan untuk mengambil gambar kucing berdasarkan breed ID.

### Request

```text
GET /v1/images/search?breed_ids=BREED_ID
```

### Full URL Contoh

```text
https://api.thecatapi.com/v1/images/search?breed_ids=beng
```

### Fungsi di Aplikasi

Digunakan untuk:

1. Menampilkan gambar di Home Screen.
2. Menampilkan gambar di Detail Screen.

### Data yang Diambil

1. Image ID.
2. Image URL.
3. Width.
4. Height.

Catatan implementasi: pada kode saat ini, gambar ras kucing tidak diambil lewat request `/v1/images/search`. Sebaliknya, `CatBreed.imageUrl` dibentuk langsung dari `reference_image_id` digabung dengan `catImageBaseUrl` (`https://cdn2.thecatapi.com/images/{id}.jpg`). Endpoint image search bersifat opsional.

---

## 3.3 Search Cat Breed

Untuk versi sederhana, search dapat dilakukan secara lokal dari data breed yang sudah diambil.

### Alur Search Lokal

```text
Fetch all breeds dari API
    ↓
Simpan ke list catBreeds
    ↓
User mengetik keyword
    ↓
Filter list berdasarkan name/origin/temperament
    ↓
Tampilkan hasil search
```

Catatan:

Search lokal lebih sederhana daripada membuat request API tambahan, dan sudah cukup untuk project kuliah.

---

## 3.4 Get Cat Fact

Endpoint ini digunakan untuk mengambil fakta kucing.

### Request

```text
GET /fact
```

### Full URL

```text
https://catfact.ninja/fact
```

### Fungsi di Aplikasi

Digunakan pada:

```text
Home Screen - Cat Fact Card
```

### Data yang Diambil

1. Fact text.
2. Length jika tersedia.

---

## 4. Struktur Response API

## 4.1 Response Cat Breed List

Contoh bentuk response sederhana:

```json
[
  {
    "id": "abys",
    "name": "Abyssinian",
    "origin": "Egypt",
    "temperament": "Active, Energetic, Independent, Intelligent, Gentle",
    "life_span": "14 - 15",
    "description": "The Abyssinian is easy to care for...",
    "weight": {
      "metric": "3 - 5"
    },
    "reference_image_id": "0XYvRd7oD"
  }
]
```

### Field yang Digunakan

| Field API            | Digunakan Sebagai  | Keterangan          |
| -------------------- | ------------------ | ------------------- |
| `id`                 | `breedId`          | ID ras dari API     |
| `name`               | `name`             | Nama ras kucing     |
| `origin`             | `origin`           | Asal ras            |
| `temperament`        | `temperament`      | Karakteristik       |
| `life_span`          | `lifeSpan`         | Umur rata-rata      |
| `weight.metric`      | `weight`           | Berat rata-rata     |
| `description`        | `description`      | Deskripsi ras       |
| `reference_image_id` | `referenceImageId` | ID referensi gambar |

---

## 4.2 Response Cat Image

Contoh response:

```json
[
  {
    "id": "0XYvRd7oD",
    "url": "https://cdn2.thecatapi.com/images/0XYvRd7oD.jpg",
    "width": 1204,
    "height": 1445
  }
]
```

### Field yang Digunakan

| Field API | Digunakan Sebagai | Keterangan |
| --------- | ----------------- | ---------- |
| `id`      | `imageId`         | ID gambar  |
| `url`     | `imageUrl`        | URL gambar |

---

## 4.3 Response Cat Fact

Contoh response CatFact Ninja:

```json
{
  "fact": "Cats have five toes on their front paws, but only four on the back ones.",
  "length": 75
}
```

### Field yang Digunakan

| Field API | Digunakan Sebagai | Keterangan             |
| --------- | ----------------- | ---------------------- |
| `fact`    | `catFact`         | Fakta kucing           |
| `length`  | `factLength`      | Panjang teks, opsional |

---

## 5. Model Data

Project menggunakan model sederhana dengan `fromMap()` dan `toMap()` manual.

Tidak menggunakan:

1. Freezed.
2. Json Serializable.
3. Build Runner.
4. Immutable pattern.
5. CopyWith.

Model mengikuti aturan sederhana dari `AGENTS.md`: field public, mutable, dan mapping manual.

---

## 5.1 Model CatBreed

Model `CatBreed` digunakan untuk data ras kucing dari API.

File:

```text
lib/model/cat_breed.dart
```

Field:

| Field              | Tipe   | Keterangan          |
| ------------------ | ------ | ------------------- |
| `breedId`          | String | ID ras dari API     |
| `name`             | String | Nama ras kucing     |
| `origin`           | String | Asal ras            |
| `temperament`      | String | Karakteristik       |
| `lifeSpan`         | String | Umur rata-rata      |
| `weight`           | String | Berat rata-rata     |
| `description`      | String | Deskripsi ras       |
| `referenceImageId` | String | ID referensi gambar |
| `imageUrl`         | String | URL gambar kucing   |

Catatan:

1. Field dibuat public.
2. Field tidak perlu final.
3. Jika data API kosong, gunakan string kosong atau `Data tidak tersedia`.
4. `imageUrl` dibentuk dari `reference_image_id` digabung dengan `catImageBaseUrl` (misal `https://cdn2.thecatapi.com/images/{id}.jpg`).

---

## 5.2 Model MyCat

Model `MyCat` digunakan untuk data kucing yang disimpan di SQLite.

File:

```text
lib/model/my_cat.dart
```

Field:

| Field            | Tipe   | Keterangan                    |
| ---------------- | ------ | ----------------------------- |
| `id`             | int?   | ID lokal SQLite               |
| `breedId`        | String | ID ras dari API, boleh kosong |
| `catName`        | String | Nama kucing                   |
| `breedName`      | String | Nama ras kucing               |
| `origin`         | String | Asal ras                      |
| `temperament`    | String | Karakteristik                 |
| `imageUrl`       | String | URL gambar dari API           |
| `localImagePath` | String | Path foto dari kamera         |
| `age`            | String | Umur kucing                   |
| `gender`         | String | Jenis kelamin                 |
| `groomingNote`   | String | Catatan grooming              |
| `careNote`       | String | Catatan perawatan/kesehatan   |
| `createdAt`      | String | Tanggal dibuat                |

Catatan:

1. `id` boleh null saat data belum masuk ke SQLite.
2. `breedId` boleh kosong untuk data manual.
3. `localImagePath` boleh kosong.
4. `imageUrl` boleh kosong.
5. `age` dan `gender` disimpan sebagai `String` agar sederhana.

---

## 5.3 Model User

Model `User` digunakan untuk akun pengguna yang disimpan di SQLite.

File:

```text
lib/model/user.dart
```

Field:

| Field      | Tipe   | Keterangan                |
| ---------- | ------ | ------------------------- |
| `id`       | int?   | ID lokal SQLite           |
| `name`     | String | Nama pengguna             |
| `username` | String | Username (unik)           |
| `password` | String | Password                  |
| `createdAt`| String | Tanggal akun dibuat      |

Catatan:

1. Field dibuat public dan mutable.
2. `id` boleh null saat insert.
3. `username` harus unik (dicek via `isUsernameExists`).

---

## 6. SQLite Database

## 6.1 Nama Database

Nama database:

```text
catpedia.db
```

---

## 6.2 Versi Database

Versi database saat ini:

```text
2
```

---

## 6.3 Table

Nama table:

```text
my_cats
```

Table ini menyimpan data kucing milik pengguna.

---

## 6.4 Struktur Table `my_cats`

| Kolom              | Tipe SQLite                       | Keterangan                  |
| ------------------ | --------------------------------- | --------------------------- |
| `id`               | INTEGER PRIMARY KEY AUTOINCREMENT | ID lokal                    |
| `breed_id`         | TEXT                              | ID ras dari API             |
| `cat_name`         | TEXT                              | Nama kucing                 |
| `breed_name`       | TEXT                              | Nama ras kucing             |
| `origin`           | TEXT                              | Asal ras                    |
| `temperament`      | TEXT                              | Karakteristik               |
| `image_url`        | TEXT                              | URL gambar dari API         |
| `local_image_path` | TEXT                              | Path foto lokal dari kamera |
| `age`              | TEXT                              | Umur kucing                 |
| `gender`           | TEXT                              | Jenis kelamin               |
| `grooming_note`    | TEXT                              | Catatan grooming            |
| `care_note`        | TEXT                              | Catatan perawatan           |
| `created_at`       | TEXT                              | Tanggal dibuat              |

---

## 6.5 SQL Create Table

```sql
CREATE TABLE my_cats (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  breed_id TEXT,
  cat_name TEXT,
  breed_name TEXT,
  origin TEXT,
  temperament TEXT,
  image_url TEXT,
  local_image_path TEXT,
  age TEXT,
  gender TEXT,
  grooming_note TEXT,
  care_note TEXT,
  created_at TEXT
);
```

---

## 6.6 Tabel `users`

Tabel ini menyimpan akun pengguna hasil registrasi.

### Struktur Table `users`

| Kolom       | Tipe SQLite             | Keterangan        |
| ----------- | ----------------------- | ----------------- |
| `id`        | INTEGER PRIMARY KEY AUTOINCREMENT | ID lokal |
| `name`      | TEXT                    | Nama pengguna     |
| `username`  | TEXT UNIQUE             | Username unik     |
| `password`  | TEXT                    | Password          |
| `created_at`| TEXT                    | Tanggal dibuat    |

### SQL Create Table

```sql
CREATE TABLE users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT,
  username TEXT UNIQUE,
  password TEXT,
  created_at TEXT
);
```

---

## 7. Provider Database

Database provider digunakan untuk membuka database SQLite.

File:

```text
lib/provider/database_provider.dart
```

Tanggung jawab:

1. Membuat koneksi database.
2. Membuat database jika belum ada.
3. Membuat table `my_cats`.
4. Menyediakan object database untuk dataaccess.

Catatan:

Database provider dibuat sebagai singleton sederhana agar koneksi database tidak dibuat berulang-ulang.

Gunakan:

```text
sqflite
path
path_provider
```

Untuk path database, gunakan `getApplicationDocumentsDirectory()` dari `path_provider` dan `join()` dari `path`.

---

## 8. DataAccess

DataAccess digunakan untuk fungsi CRUD SQLite.

File:

```text
lib/dataaccess/my_cat_dataaccess.dart
```

Fungsi yang dibutuhkan:

| Fungsi            | Keterangan                              |
| ----------------- | --------------------------------------- |
| `insertCat()`     | Menambah data kucing ke SQLite          |
| `getAllCats()`    | Mengambil semua data kucing dari SQLite |
| `getCatById()`    | Mengambil data kucing berdasarkan ID    |
| `updateCat()`     | Mengubah data kucing                    |
| `deleteCat()`     | Menghapus data kucing                   |
| `deleteAllCats()` | Opsional, untuk reset data                  |

---

## 8.1 DataAccess `users`

File:

```text
lib/dataaccess/user_dataaccess.dart
```

Fungsi yang dibutuhkan:

| Fungsi                | Keterangan                              |
| --------------------- | ---------------------------------------- |
| `insertUser()`        | Menambah akun user ke SQLite             |
| `getUserByUsername()` | Mengambil user berdasarkan username      |
| `loginUser()`         | Validasi username & password saat login  |
| `isUsernameExists()`  | Mengecek apakah username sudah terpakai  |

---

## 9. CRUD SQLite

## 9.1 Insert Cat

Digunakan ketika:

1. Pengguna menyimpan ras kucing dari API ke My Cats.
2. Pengguna menambahkan data kucing pribadi melalui form.

Data masuk ke table:

```text
my_cats
```

---

## 9.2 Read Cats

Digunakan pada:

```text
My Cats Screen
```

Aplikasi mengambil semua data dari SQLite dan menampilkannya menggunakan ListView.

---

## 9.3 Update Cat

Digunakan pada:

```text
Cat Form Screen mode edit
```

Data yang diperbarui:

1. Nama kucing.
2. Ras kucing.
3. Umur.
4. Gender.
5. Catatan grooming.
6. Catatan perawatan.
7. Path foto lokal.

---

## 9.4 Delete Cat

Digunakan pada:

```text
My Cats Screen
```

Sebelum delete, tampilkan dialog konfirmasi.

---

## 10. Relasi API dan SQLite

Data dari API dapat disimpan ke SQLite.

Alur:

```text
Home Screen
    ↓
Pilih ras kucing
    ↓
Detail Screen
    ↓
Klik Save to My Cats
    ↓
Data disimpan ke SQLite
    ↓
My Cats Screen menampilkan data
```

Mapping data API ke SQLite:

| Data API       | Kolom SQLite  |
| -------------- | ------------- |
| `id`           | `breed_id`    |
| `name`         | `breed_name`  |
| `origin`       | `origin`      |
| `temperament`  | `temperament` |
| `imageUrl`     | `image_url`   |
| `description`  | `care_note`   |
| manual/default | `cat_name`    |

Untuk data yang disimpan dari API, `cat_name` dapat diisi sama dengan `breed_name` terlebih dahulu agar tetap sederhana.

---

## 11. Data Kucing Manual

Pengguna juga dapat menambahkan data kucing secara manual tanpa data dari API.

Untuk data manual:

| Kolom              | Nilai                           |
| ------------------ | ------------------------------- |
| `breed_id`         | kosong                          |
| `cat_name`         | Diisi user                      |
| `breed_name`       | Diisi user                      |
| `origin`           | kosong atau diisi user jika ada |
| `temperament`      | kosong atau diisi user jika ada |
| `image_url`        | kosong                          |
| `local_image_path` | Path foto lokal jika ada        |
| `age`              | Diisi user                      |
| `gender`           | Diisi user                      |
| `grooming_note`    | Diisi user                      |
| `care_note`        | Diisi user                      |
| `created_at`       | Tanggal saat data dibuat        |

---

## 12. Controller yang Menggunakan API dan Database

## 12.0 AuthController

File:

```text
lib/controller/auth_controller.dart
```

Tanggung jawab:

1. Mengecek status login dari SharedPreferences.
2. Registrasi user baru ke tabel `users` (`registerUser()`).
3. Login memvalidasi username & password via `UserDataAccess.loginUser()`.
4. Logout menghapus status login.
5. Menyimpan `currentUsername` dan `currentName` untuk tampilan Profile.

State yang dibutuhkan:

```text
isLoading
isLoggedIn
currentUsername
currentName
```

---

## 12.1 CatController

File:

```text
lib/controller/cat_controller.dart
```

Tanggung jawab:

1. Mengambil daftar ras kucing dari API.
2. Mengambil gambar kucing berdasarkan breed.
3. Search ras kucing.
4. Mengambil cat fact.
5. Menyimpan state loading.
6. Menyimpan list ras kucing.
7. Menampilkan error menggunakan snackbar.

State yang dibutuhkan:

```text
catBreeds
filteredCatBreeds
selectedCatBreed
catFact
isLoading
isFactLoading
keyword
```

---

## 12.2 MyCatController

File:

```text
lib/controller/my_cat_controller.dart
```

Tanggung jawab:

1. Mengambil data My Cats dari SQLite.
2. Menambah data kucing ke SQLite.
3. Mengedit data kucing.
4. Menghapus data kucing.
5. Mengambil foto dari kamera.
6. Menyimpan state form sederhana.

State yang dibutuhkan:

```text
myCats
isLoading
imagePath
```

---

## 13. Format Tanggal

Package:

```text
intl
```

Format tanggal yang digunakan:

```text
yyyy-MM-dd HH:mm:ss
```

Contoh:

```text
2026-07-10 14:30:00
```

Tanggal disimpan pada kolom:

```text
created_at
```

---

## 14. Penanganan Data Kosong

## 14.1 Data API Kosong

Jika gambar API kosong:

```text
Gunakan placeholder image
```

Jika nama ras kosong:

```text
Ras kucing tanpa nama
```

Jika origin kosong:

```text
Data origin tidak tersedia
```

Jika temperament kosong:

```text
Data temperament tidak tersedia
```

Jika description kosong:

```text
Data deskripsi tidak tersedia
```

---

## 14.2 Data SQLite Kosong

Jika My Cats kosong:

```text
Belum ada data kucing di My Cats.
```

---

## 15. Error Handling

Error handling dibuat sederhana menggunakan try-catch.

## 15.1 Error API

Jika API gagal:

1. Set `isLoading` menjadi false.
2. Tampilkan snackbar.
3. Jangan crash aplikasi.

Pesan:

```text
Gagal mengambil data ras kucing
```

---

## 15.2 Error Cat Fact

Jika API cat fact gagal:

1. Jangan crash aplikasi.
2. Tampilkan teks default.

Default fact:

```text
Cats are unique animals with different personalities.
```

---

## 15.3 Error SQLite

Jika SQLite gagal:

1. Tampilkan snackbar.
2. Jangan crash aplikasi.

Pesan:

```text
Terjadi kesalahan database
```

---

## 15.4 Error Camera

Jika kamera gagal:

1. Tampilkan snackbar.
2. Jangan simpan path kosong sebagai error.

Pesan:

```text
Gagal mengambil foto
```

---

## 16. Security API

Untuk project ini, security API dibuat sederhana.

Aturan:

1. Base URL dan API key disimpan di satu file constants.
2. API key tidak ditulis langsung di screen.
3. API request dilakukan dari controller.
4. Jangan print API key di console.
5. Jangan tampilkan API key di UI.
6. Gunakan try-catch saat request API.

File yang disarankan:

```text
lib/utils/constants.dart
```

Isi minimal:

```dart
const String catBaseUrl = "https://api.thecatapi.com";
const String catApiKey = "ISI_API_KEY_KAMU";
const String catFactBaseUrl = "https://catfact.ninja";
```

---

## 17. Contoh Struktur File Terkait API dan Database

```text
lib/
  model/
    cat_breed.dart
    my_cat.dart
    user.dart

  controller/
    auth_controller.dart
    cat_controller.dart
    my_cat_controller.dart

  provider/
    database_provider.dart

  dataaccess/
    my_cat_dataaccess.dart
    user_dataaccess.dart

  screen/
    register_screen.dart
    main_screen.dart

  utils/
    constants.dart
```

---

## 18. Urutan Implementasi

Urutan pengerjaan yang disarankan:

1. Buat `utils/constants.dart`.
2. Buat model `cat_breed.dart`.
3. Buat model `my_cat.dart`.
4. Buat `cat_controller.dart`.
5. Tampilkan data API di Home Screen.
6. Buat cat fact card.
7. Buat `database_provider.dart`.
8. Buat `my_cat_dataaccess.dart`.
9. Buat `my_cat_controller.dart`.
10. Tampilkan data SQLite di My Cats Screen.
11. Tambahkan fungsi insert.
12. Tambahkan fungsi update.
13. Tambahkan fungsi delete.
14. Tambahkan kamera.
15. Tambahkan error handling sederhana.

---

## 19. Catatan Penting untuk Coding

1. Jangan membuat folder `repository/`.
2. Jangan membuat folder `usecase/`.
3. Jangan membuat folder `services/`.
4. Jangan menggunakan Dio.
5. Jangan menggunakan Firebase.
6. Jangan menggunakan code generator.
7. Jangan menggunakan immutable model.
8. Gunakan `fromMap()` dan `toMap()` manual.
9. Gunakan `GetxController`.
10. Gunakan `Obx()` untuk update UI.
11. Gunakan `Get.snackbar()` untuk pesan berhasil atau gagal.
12. Gunakan `Get.dialog()` untuk konfirmasi.
13. Gunakan `path_provider` untuk menentukan lokasi database.

---

## 20. Kesimpulan

Rancangan API dan database pada CatPedia dibuat sederhana agar sesuai dengan materi perkuliahan. Public API digunakan untuk mengambil data ras kucing dan cat fact, sedangkan SQLite digunakan untuk menyimpan data My Cats.

Dengan rancangan ini, aplikasi sudah dapat menerapkan REST API, SQLite, CRUD, form, ListView, kamera, dan security API secara sederhana tanpa menggunakan arsitektur yang terlalu kompleks.

Lanjut berikutnya: **`05_project_plan.md`**.

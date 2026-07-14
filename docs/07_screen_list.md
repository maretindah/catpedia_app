# Screen List - CatPedia

## 1. Ringkasan

Dokumen ini berisi daftar screen yang dibutuhkan dalam project **CatPedia**.

Setiap screen dijelaskan berdasarkan:

1. Nama screen.
2. Fungsi screen.
3. Komponen UI.
4. Controller yang digunakan.
5. State yang dibutuhkan.
6. Aksi user.
7. Navigasi.

Dokumen ini dibuat agar implementasi UI dan logic aplikasi lebih mudah dipahami.

Project menggunakan:

- Flutter
- GetX
- REST API
- SQLite
- SharedPreferences
- Image Picker

Struktur project mengikuti MVC sederhana sesuai `AGENTS.md`:

```text id="9hwg2v"
lib/
  main.dart
  model/
  controller/
  screen/
  dataaccess/
  provider/
  utils/
```

---

## 2. Daftar Screen Utama

| No  | Screen           | File                       | Fungsi                               |
| --- | ---------------- | -------------------------- | ------------------------------------ |
| 1   | Splash Screen    | `splash_screen.dart`       | Mengecek status login                |
| 2   | Login Screen     | `login_screen.dart`        | Form login sederhana                 |
| 2a  | Register Screen  | `register_screen.dart`     | Form registrasi user (SQLite)        |
| 2b  | Main Screen      | `main_screen.dart`         | Container bottom-nav: Home, My Cats, Profile |
| 3   | Home Screen      | `home_screen.dart`         | Menampilkan list ras kucing dari API |
| 4   | Detail Screen    | `detail_screen.dart`       | Menampilkan detail ras kucing        |
| 5   | My Cats Screen   | `my_cats_screen.dart`      | Menampilkan data kucing dari SQLite  |
| 6   | Cat Form Screen  | `cat_form_screen.dart`     | Form tambah dan edit data kucing     |
| 7   | Profile Screen   | `profile_screen.dart`      | Profil sederhana dan logout          |
| 8   | State Components | Komponen di screen terkait | Empty state dan error state          |

---

## 3. Splash Screen

## 3.1 File

```text id="pvr2t5"
lib/screen/splash_screen.dart
```

## 3.2 Fungsi

Splash Screen adalah halaman pertama yang muncul saat aplikasi dibuka. Screen ini digunakan untuk mengecek apakah pengguna sudah login atau belum.

## 3.3 Komponen UI

| Komponen                  | Keterangan                |
| ------------------------- | ------------------------- |
| Scaffold                  | Struktur utama halaman    |
| Container                 | Background                |
| Column                    | Menyusun logo dan teks    |
| Icon                      | Cat icon atau pets icon   |
| Text                      | Nama aplikasi dan tagline |
| CircularProgressIndicator | Loading sederhana         |

## 3.4 Controller

| Controller       | Fungsi                |
| ---------------- | --------------------- |
| `AuthController` | Mengecek status login |

## 3.5 State

| State        | Keterangan                          |
| ------------ | ----------------------------------- |
| `isLoggedIn` | Status login dari SharedPreferences |

## 3.6 Aksi

Tidak ada aksi user langsung.

## 3.7 Navigasi

| Kondisi          | Navigasi     |
| ---------------- | ------------ |
| User sudah login | Home Screen  |
| User belum login | Login Screen |

## 3.8 Catatan Implementasi

1. Gunakan `Future.delayed()` singkat jika ingin splash terasa natural.
2. Gunakan `Get.offAll()` agar user tidak kembali ke splash.
3. Jangan membuat animasi kompleks.

---

## 4. Login Screen

## 4.1 File

```text id="8bfc37"
lib/screen/login_screen.dart
```

## 4.2 Fungsi

Login Screen digunakan agar pengguna dapat masuk ke aplikasi.

Login pada versi MVP bersifat sederhana dan tidak menggunakan backend. Login memvalidasi `username` dan `password` terhadap tabel SQLite `users`, dan dari Login Screen terdapat tautan ke Register Screen untuk membuat akun baru.

## 4.3 Komponen UI

| Komponen              | Keterangan                     |
| --------------------- | ------------------------------ |
| Scaffold              | Struktur utama                 |
| SingleChildScrollView | Agar aman saat keyboard muncul |
| Form                  | Form login                     |
| TextFormField         | Input username dan password    |
| ElevatedButton        | Tombol login                   |
| Icon                  | Cat icon atau pets icon        |
| Text                  | App name dan tagline           |

## 4.4 Controller

| Controller       | Fungsi                     |
| ---------------- | -------------------------- |
| `AuthController` | Login, simpan status login |

## 4.5 State

| State                | Keterangan                                |
| -------------------- | ----------------------------------------- |
| `usernameController` | Text editing controller username          |
| `passwordController` | Text editing controller password          |
| `isLoading`          | Loading saat proses login jika dibutuhkan |

## 4.6 Validasi

| Field    | Validasi    |
| -------- | ----------- |
| Username | Wajib diisi |
| Password | Wajib diisi |

## 4.7 Data Login

Login memvalidasi `username` dan `password` terhadap tabel SQLite `users`. Aplikasi tidak memiliki akun bawaan, sehingga pengguna harus register terlebih dahulu lewat Register Screen.

## 4.8 Aksi User

| Aksi             | Hasil                     |
| ---------------- | ------------------------- |
| Mengisi username | Input username berubah    |
| Mengisi password | Input password berubah    |
| Klik Login       | Validasi dan proses login |

## 4.9 Navigasi

| Kondisi        | Navigasi              |
| -------------- | --------------------- |
| Login berhasil | Home Screen           |
| Login gagal    | Tetap di Login Screen |

## 4.10 Catatan Implementasi

1. Gunakan `GlobalKey<FormState>`.
2. Gunakan `TextFormField` dengan validator.
3. Gunakan `Get.snackbar()` untuk pesan error atau sukses.
4. Gunakan `Get.offAll()` setelah login berhasil.

---

## 4.11 Register Screen

### 4.11.1 File

```text
lib/screen/register_screen.dart
```

### 4.11.2 Fungsi

Register Screen digunakan agar pengguna dapat membuat akun baru yang disimpan di tabel SQLite `users`.

### 4.11.3 Komponen UI

| Komponen              | Keterangan                     |
| --------------------- | ------------------------------ |
| Scaffold              | Struktur utama                 |
| SingleChildScrollView | Agar aman saat keyboard muncul |
| Form                  | Form register                  |
| TextFormField         | Input name, username, password, konfirmasi |
| ElevatedButton        | Tombol register                |
| TextButton            | Kembali ke Login Screen        |

### 4.11.4 Controller

| Controller       | Fungsi                  |
| ---------------- | ----------------------- |
| `AuthController` | `registerUser()`        |

### 4.11.5 Validasi

| Field     | Validasi                               |
| --------- | -------------------------------------- |
| Name      | Wajib diisi                            |
| Username  | Wajib diisi, minimal 4 karakter        |
| Password  | Wajib diisi, minimal 6 karakter        |
| Confirm   | Sama dengan password                   |

### 4.11.6 Navigasi

| Kondisi        | Navigasi                       |
| -------------- | ------------------------------ |
| Registrasi berhasil | Kembali ke Login Screen   |
| Batal          | Kembali ke Login Screen        |

---

## 4.12 Main Screen

### 4.12.1 File

```text
lib/screen/main_screen.dart
```

### 4.12.2 Fungsi

Main Screen adalah container pasca-login yang menyediakan `BottomNavigationBar` dengan tiga tab: Home, My Cats, dan Profile. Splash mengarahkan pengguna ke Main Screen (tab Home) bila sudah login.

### 4.12.3 Komponen UI

| Komponen           | Keterangan                                 |
| ------------------ | ------------------------------------------ |
| Scaffold           | Struktur utama                             |
| IndexedStack       | Menampilkan screen aktif                   |
| BottomNavigationBar| Navigasi Home, My Cats, Profile            |

### 4.12.4 Screen yang Dikelola

| Tab      | Screen           |
| -------- | ---------------- |
| Home     | `home_screen.dart` |
| My Cats  | `my_cats_screen.dart` |
| Profile  | `profile_screen.dart` |

---

## 5. Home Screen

## 5.1 File

```text id="6c4ckg"
lib/screen/home_screen.dart
```

## 5.2 Fungsi

Home Screen adalah halaman utama aplikasi. Screen ini menampilkan daftar ras kucing dari public API dan cat fact card.

## 5.3 Komponen UI

| Komponen                  | Keterangan                                     |
| ------------------------- | ---------------------------------------------- |
| Scaffold                  | Struktur utama                                 |
| AppBar                    | Judul CatPedia dan aksi profile / My Cats      |
| TextField                 | Search ras kucing                              |
| Card                      | Cat Fact Card                                  |
| ListView                  | Menampilkan daftar ras kucing                  |
| Card                      | Item ras kucing                                |
| CachedNetworkImage        | Gambar kucing dari URL                         |
| CircularProgressIndicator | Loading state                                  |
| BottomNavigationBar       | Navigasi Home, My Cats, Profile jika digunakan |
| IconButton                | Search, My Cats, Profile                       |

## 5.4 Controller

| Controller        | Fungsi                                 |
| ----------------- | -------------------------------------- |
| `CatController`   | Mengambil data ras kucing dan cat fact |
| `AuthController`  | Logout jika tombol logout ada          |
| `MyCatController` | Opsional untuk jumlah saved cats       |

## 5.5 State

| State               | Keterangan               |
| ------------------- | ------------------------ |
| `catBreeds`         | List ras kucing dari API |
| `filteredCatBreeds` | List hasil search        |
| `selectedCatBreed`  | Ras kucing yang dipilih  |
| `catFact`           | Fakta kucing             |
| `isLoading`         | Loading data API         |
| `isFactLoading`     | Loading cat fact         |
| `keyword`           | Keyword pencarian        |

## 5.6 Aksi User

| Aksi                | Hasil                                 |
| ------------------- | ------------------------------------- |
| Membuka Home        | API breed list dan cat fact dipanggil |
| Klik cat breed card | Masuk ke Detail Screen                |
| Mengetik search     | Mengubah keyword                      |
| Klik tombol search  | Filter ras kucing                     |
| Klik refresh fact   | Mengambil cat fact baru               |
| Klik My Cats        | Masuk ke My Cats Screen               |
| Klik Profile        | Masuk ke Profile Screen               |

## 5.7 Navigasi

| Aksi                | Navigasi       |
| ------------------- | -------------- |
| Klik cat breed card | Detail Screen  |
| Klik My Cats        | My Cats Screen |
| Klik Profile        | Profile Screen |

## 5.8 Kondisi UI

| Kondisi        | Tampilan                  |
| -------------- | ------------------------- |
| Loading        | CircularProgressIndicator |
| Data tersedia  | ListView Cat Breed Card   |
| Data kosong    | Empty State               |
| Error API      | Error State atau snackbar |
| Cat fact gagal | Teks fact default         |

## 5.9 Catatan Implementasi

1. Gunakan `Obx()` untuk membaca `filteredCatBreeds`, `catFact`, dan `isLoading`.
2. Search cukup lokal dari list yang sudah diambil.
3. Gunakan ListView.builder.
4. Jika gambar kosong, tampilkan placeholder.
5. Jangan membuat filter kompleks untuk MVP.

---

## 6. Detail Screen

## 6.1 File

```text id="t13pjg"
lib/screen/detail_screen.dart
```

## 6.2 Fungsi

Detail Screen digunakan untuk menampilkan informasi detail ras kucing yang dipilih dari Home Screen.

## 6.3 Komponen UI

| Komponen                   | Keterangan                                 |
| -------------------------- | ------------------------------------------ |
| Scaffold                   | Struktur utama                             |
| AppBar                     | Tombol back dan judul detail               |
| Image / CachedNetworkImage | Gambar kucing                              |
| Text                       | Nama ras, origin, temperament, description |
| Card / Container           | Info life span dan weight                  |
| ElevatedButton             | Save to My Cats                            |
| Icon                       | Pets, info, calendar, scale icon           |
| CircularProgressIndicator  | Loading detail jika dibutuhkan             |

## 6.4 Controller

| Controller        | Fungsi                                   |
| ----------------- | ---------------------------------------- |
| `CatController`   | Menyimpan selected breed jika dibutuhkan |
| `MyCatController` | Menyimpan ras kucing ke SQLite           |

## 6.5 State

| State              | Keterangan                            |
| ------------------ | ------------------------------------- |
| `selectedCatBreed` | Data detail ras kucing                |
| `isLoading`        | Loading detail jika digunakan         |
| `myCats`           | Data kucing tersimpan jika diperlukan |

## 6.6 Aksi User

| Aksi                 | Hasil                    |
| -------------------- | ------------------------ |
| Membuka detail       | Detail ras kucing tampil |
| Klik Save to My Cats | Simpan data ke SQLite    |
| Klik Back            | Kembali ke Home          |

## 6.7 Navigasi

| Aksi          | Navigasi                            |
| ------------- | ----------------------------------- |
| Back          | Home Screen                         |
| Save berhasil | Tetap di Detail atau menuju My Cats |

## 6.8 Kondisi UI

| Kondisi         | Tampilan                 |
| --------------- | ------------------------ |
| Detail tersedia | Detail ras kucing tampil |
| Gambar kosong   | Placeholder image        |
| Error           | Snackbar error           |

## 6.9 Catatan Implementasi

1. Data dapat dikirim dari Home ke Detail menggunakan argument GetX.
2. Tombol Save memanggil `MyCatController`.
3. Gunakan `Get.snackbar()` setelah berhasil menyimpan.
4. Untuk data dari API, `catName` bisa diisi sama dengan `breedName` agar sederhana.

---

## 7. My Cats Screen

## 7.1 File

```text id="am165v"
lib/screen/my_cats_screen.dart
```

## 7.2 Fungsi

My Cats Screen digunakan untuk menampilkan data kucing yang disimpan pengguna di SQLite.

## 7.3 Komponen UI

| Komponen             | Keterangan                                     |
| -------------------- | ---------------------------------------------- |
| Scaffold             | Struktur utama                                 |
| AppBar               | Judul My Cats                                  |
| ListView             | List data kucing dari SQLite                   |
| Card                 | Item kucing                                    |
| Image.file           | Foto lokal                                     |
| CachedNetworkImage   | Gambar dari URL API                            |
| FloatingActionButton | Tambah data kucing                             |
| IconButton           | Edit dan delete                                |
| BottomNavigationBar  | Navigasi Home, My Cats, Profile jika digunakan |

## 7.4 Controller

| Controller        | Fungsi                        |
| ----------------- | ----------------------------- |
| `MyCatController` | CRUD SQLite dan kamera        |
| `AuthController`  | Opsional untuk logout/profile |

## 7.5 State

| State       | Keterangan                     |
| ----------- | ------------------------------ |
| `myCats`    | List data kucing dari SQLite   |
| `isLoading` | Loading data SQLite            |
| `imagePath` | Path foto lokal jika digunakan |

## 7.6 Aksi User

| Aksi            | Hasil                       |
| --------------- | --------------------------- |
| Membuka My Cats | Data SQLite dimuat          |
| Klik Add        | Masuk ke Cat Form mode add  |
| Klik Edit       | Masuk ke Cat Form mode edit |
| Klik Delete     | Dialog konfirmasi hapus     |
| Klik Home       | Kembali ke Home             |
| Klik Profile    | Masuk ke Profile            |

## 7.7 Navigasi

| Aksi     | Navigasi                  |
| -------- | ------------------------- |
| Add Cat  | Cat Form Screen mode add  |
| Edit Cat | Cat Form Screen mode edit |
| Home     | Home Screen               |
| Profile  | Profile Screen            |

## 7.8 Kondisi UI

| Kondisi         | Tampilan                  |
| --------------- | ------------------------- |
| Loading         | CircularProgressIndicator |
| Data tersedia   | ListView My Cats          |
| Data kosong     | Empty State               |
| Delete berhasil | Snackbar dan refresh list |

## 7.9 Catatan Implementasi

1. Gunakan `Obx()` untuk list `myCats`.
2. Panggil `getAllCats()` atau `loadCats()` saat screen dibuka.
3. Untuk gambar, prioritaskan `localImagePath`, lalu `imageUrl`.
4. Delete harus menggunakan dialog konfirmasi.

---

## 8. Cat Form Screen

## 8.1 File

```text id="2fw4d4"
lib/screen/cat_form_screen.dart
```

## 8.2 Fungsi

Cat Form Screen digunakan untuk dua mode:

1. Add Cat
2. Edit Cat

Agar project sederhana, add dan edit menggunakan satu file screen yang sama.

## 8.3 Mode Screen

| Mode | Keterangan                         |
| ---- | ---------------------------------- |
| Add  | Form kosong untuk data kucing baru |
| Edit | Form terisi data lama              |

## 8.4 Komponen UI

| Komponen              | Keterangan                                 |
| --------------------- | ------------------------------------------ |
| Scaffold              | Struktur utama                             |
| AppBar                | Judul Add Cat atau Edit Cat                |
| SingleChildScrollView | Agar form aman saat keyboard muncul        |
| Form                  | Form input                                 |
| TextFormField         | Input data kucing                          |
| Image.file            | Preview foto lokal                         |
| CachedNetworkImage    | Gambar API jika mode edit dari saved breed |
| Container             | Placeholder foto                           |
| IconButton            | Tombol kamera                              |
| ElevatedButton        | Save atau Update                           |
| OutlinedButton        | Delete opsional pada mode edit             |

## 8.5 Controller

| Controller        | Fungsi                 |
| ----------------- | ---------------------- |
| `MyCatController` | Insert, update, kamera |

## 8.6 State

| State                    | Keterangan                 |
| ------------------------ | -------------------------- |
| `catNameController`      | Input nama kucing          |
| `breedNameController`    | Input ras kucing           |
| `ageController`          | Input umur                 |
| `genderController`       | Input gender               |
| `groomingNoteController` | Input catatan grooming     |
| `careNoteController`     | Input catatan perawatan    |
| `imagePath`              | Path foto                  |
| `isLoading`              | Loading saat simpan/update |

## 8.7 Form Field

| Field         | Wajib | Keterangan        |
| ------------- | ----- | ----------------- |
| Cat Name      | Ya    | Nama kucing       |
| Breed Name    | Ya    | Nama ras kucing   |
| Age           | Tidak | Umur kucing       |
| Gender        | Tidak | Jenis kelamin     |
| Grooming Note | Tidak | Catatan grooming  |
| Care Note     | Tidak | Catatan perawatan |
| Photo         | Tidak | Foto kucing       |

## 8.8 Aksi User

| Aksi            | Hasil                           |
| --------------- | ------------------------------- |
| Isi form        | Data masuk ke controller        |
| Klik kamera     | Buka kamera dengan image_picker |
| Klik Save Cat   | Insert data ke SQLite           |
| Klik Update Cat | Update data SQLite              |
| Klik Back       | Kembali ke My Cats              |

## 8.9 Navigasi

| Kondisi         | Navigasi       |
| --------------- | -------------- |
| Save berhasil   | My Cats Screen |
| Update berhasil | My Cats Screen |
| Back            | My Cats Screen |

## 8.10 Catatan Implementasi

1. Gunakan `GlobalKey<FormState>`.
2. Gunakan validator pada field wajib.
3. Gunakan satu screen untuk add dan edit.
4. Judul AppBar berubah sesuai mode.
5. Tombol utama berubah sesuai mode.
6. Jangan membuat form terlalu panjang.
7. Gender cukup berupa TextFormField atau Dropdown sederhana jika tidak terlalu rumit.

---

## 9. Profile Screen

## 9.1 File

```text id="wgjw5k"
lib/screen/profile_screen.dart
```

## 9.2 Fungsi

Profile Screen digunakan untuk menampilkan informasi user sederhana dan tombol logout.

## 9.3 Komponen UI

| Komponen                        | Keterangan                            |
| ------------------------------- | ------------------------------------- |
| Scaffold                        | Struktur utama                        |
| AppBar                          | Judul Profile                         |
| Icon / CircleAvatar             | Avatar user                           |
| Text                            | Username dan subtitle                 |
| Card                            | Informasi saved cats dan app version  |
| ElevatedButton / OutlinedButton | Logout                                |
| BottomNavigationBar             | Home, My Cats, Profile jika digunakan |

## 9.4 Controller

| Controller        | Fungsi                                 |
| ----------------- | -------------------------------------- |
| `AuthController`  | Logout                                 |
| `MyCatController` | Mengambil jumlah data kucing tersimpan |

## 9.5 State

| State        | Keterangan                         |
| ------------ | ---------------------------------- |
| `isLoggedIn` | Status login                       |
| `myCats`     | Untuk menghitung jumlah saved cats |

## 9.6 Aksi User

| Aksi         | Hasil                    |
| ------------ | ------------------------ |
| Klik Logout  | Dialog konfirmasi logout |
| Klik Home    | Home Screen              |
| Klik My Cats | My Cats Screen           |

## 9.7 Navigasi

| Aksi            | Navigasi       |
| --------------- | -------------- |
| Home            | Home Screen    |
| My Cats         | My Cats Screen |
| Logout berhasil | Login Screen   |

## 9.8 Catatan Implementasi

1. Profile tidak perlu fitur edit.
2. Username bersifat dinamis dari `currentUsername` (hasil register/login), bukan statis `admin`.
3. App version dapat dibuat statis: `1.0.0`.
4. Logout menggunakan `Get.offAll()` ke Login Screen.

---

## 10. Empty State Component

## 10.1 Fungsi

Empty State digunakan ketika data kosong.

## 10.2 Lokasi Penggunaan

| Screen         | Kondisi                         |
| -------------- | ------------------------------- |
| Home Screen    | Search tidak menemukan data     |
| My Cats Screen | Belum ada data kucing tersimpan |

## 10.3 Komponen UI

| Komponen       | Keterangan           |
| -------------- | -------------------- |
| Icon           | Cat / empty box icon |
| Text           | Judul empty state    |
| Text           | Pesan penjelasan     |
| ElevatedButton | Aksi seperti Add Cat |

## 10.4 Contoh Teks

```text id="jjbmni"
No cats yet
Your cat list is still empty. Add your first cat to get started.
```

---

## 11. Error State Component

## 11.1 Fungsi

Error State digunakan ketika data gagal dimuat.

## 11.2 Lokasi Penggunaan

| Screen         | Kondisi             |
| -------------- | ------------------- |
| Home Screen    | API gagal           |
| Detail Screen  | Detail gagal dimuat |
| My Cats Screen | SQLite error        |

## 11.3 Komponen UI

| Komponen       | Keterangan         |
| -------------- | ------------------ |
| Icon           | Warning / wifi off |
| Text           | Judul error        |
| Text           | Pesan error        |
| ElevatedButton | Try Again          |

## 11.4 Contoh Teks

```text id="survue"
Something went wrong
Failed to load cat data. Please check your connection and try again.
```

---

## 12. Bottom Navigation

## 12.1 Menu

| Menu    | Screen         |
| ------- | -------------- |
| Home    | Home Screen    |
| My Cats | My Cats Screen |
| Profile | Profile Screen |

## 12.2 Catatan

Bottom Navigation boleh digunakan untuk mempermudah navigasi. Jika ingin lebih sederhana, Profile bisa dibuka dari AppBar dan My Cats dari tombol di Home.

Untuk konsistensi UI, disarankan menggunakan bottom navigation pada:

1. Home Screen.
2. My Cats Screen.
3. Profile Screen.

---

## 13. UI Reference Images

Referensi desain UI berada di folder:

```text id="dr56z7"
docs/ui-reference/
```

Daftar file yang disarankan untuk CatPedia:

```text id="z3mx57"
01_login_home_cat_detail.png
02_my_cats_add_cat_edit_cat.png
03_splash_profile_empty_error_states.png
```

Isi file:

| File                                       | Isi                                       |
| ------------------------------------------ | ----------------------------------------- |
| `01_login_home_cat_detail.png`             | Login, Home, Cat Breed Detail             |
| `02_my_cats_add_cat_edit_cat.png`          | My Cats, Add Cat, Edit Cat                |
| `03_splash_profile_empty_error_states.png` | Splash, Profile, Empty State, Error State |

Catatan:

Jika `AGENTS.md` masih memakai nama file referensi lama dari PlantCare, ubah agar sesuai dengan CatPedia.

---

## 14. Ringkasan Controller per Screen

| Screen          | Controller                          |
| --------------- | ----------------------------------- |
| Splash Screen   | `AuthController`                    |
| Login Screen     | `AuthController`                    |
| Register Screen  | `AuthController`                    |
| Main Screen      | Container (tanpa controller khusus) |
| Home Screen      | `CatController`, `AuthController`   |
| Detail Screen   | `CatController`, `MyCatController`  |
| My Cats Screen  | `MyCatController`                   |
| Cat Form Screen | `MyCatController`                   |
| Profile Screen  | `AuthController`, `MyCatController` |

---

## 15. Ringkasan Navigation

```text id="h6ujz5"
Splash Screen
  ├── Login Screen
  └── Home Screen

Login Screen
  ├── Home Screen
  └── Register Screen

Home Screen
  ├── Detail Screen
  ├── My Cats Screen
  └── Profile Screen

Detail Screen
  └── My Cats Screen atau Home Screen

My Cats Screen
  ├── Cat Form Screen mode add
  ├── Cat Form Screen mode edit
  ├── Home Screen
  └── Profile Screen

Profile Screen
  ├── Home Screen
  ├── My Cats Screen
  └── Login Screen setelah logout
```

---

## 16. Kesimpulan

Screen List ini menjadi panduan implementasi tampilan CatPedia. Setiap screen dibuat sederhana, sesuai dengan materi perkuliahan, dan dapat diimplementasikan menggunakan Flutter widget standar serta GetX.

Dengan dokumen ini, proses generate kode atau pengembangan manual akan lebih terarah karena setiap screen sudah memiliki fungsi, controller, state, dan alur navigasi yang jelas.

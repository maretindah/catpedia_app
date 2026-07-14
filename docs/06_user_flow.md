# User Flow - CatPedia

## 1. Ringkasan

Dokumen ini menjelaskan alur penggunaan aplikasi **CatPedia** dari awal aplikasi dibuka sampai pengguna menggunakan fitur utama.

User flow dibuat agar proses implementasi screen, navigation, controller, dan logic aplikasi menjadi lebih jelas.

CatPedia menggunakan:

- Flutter
- GetX untuk navigation dan state management
- SQLite untuk data My Cats
- TheCatAPI untuk data ras kucing
- Cat Fact API untuk fakta kucing
- SharedPreferences untuk status login
- Image Picker untuk kamera

---

## 2. Daftar Screen

Screen utama pada aplikasi:

| No  | Screen                  | Fungsi                                    |
| --- | ----------------------- | ----------------------------------------- |
| 1   | Splash Screen           | Mengecek status login pengguna            |
| 2   | Login Screen            | Form login sederhana                      |
| 2a  | Register Screen         | Form registrasi user (SQLite)             |
| 2b  | Main Screen             | Container bottom-nav: Home, My Cats, Profile |
| 3   | Home Screen             | Menampilkan daftar ras kucing dari API    |
| 4   | Cat Breed Detail Screen | Menampilkan detail ras kucing             |
| 5   | My Cats Screen          | Menampilkan data kucing dari SQLite       |
| 6   | Cat Form Screen         | Menambah dan mengedit data kucing pribadi |
| 7   | Profile Screen          | Menampilkan profil sederhana dan logout   |
| 8   | State Components        | Tampilan empty state dan error state      |

---

## 3. Alur Utama Aplikasi

Alur utama aplikasi:

```text
Aplikasi dibuka
    ↓
Splash Screen
    ↓
Cek status login
    ↓
Jika belum login → Login Screen
Jika sudah login → Main Screen (tab Home)
```

Setelah pengguna masuk ke Home Screen:

```text
Home Screen
    ├── Pilih ras kucing → Cat Breed Detail Screen
    ├── Search ras kucing → Home Screen menampilkan hasil pencarian
    ├── Refresh cat fact → Cat Fact Card diperbarui
    ├── Buka My Cats → My Cats Screen
    ├── Buka Profile → Profile Screen
    └── Logout → Login Screen
```

---

## 4. Splash Flow

## 4.1 Tujuan

Splash Screen digunakan untuk mengecek apakah pengguna sudah login atau belum.

## 4.2 Alur

```text
Aplikasi dibuka
    ↓
Splash Screen tampil
    ↓
AuthController mengecek SharedPreferences
    ↓
Apakah user sudah login?
    ├── Ya → Main Screen (tab Home)
    └── Tidak → Login Screen
```

## 4.3 State yang Digunakan

| State        | Keterangan                          |
| ------------ | ----------------------------------- |
| `isLoggedIn` | Status login dari SharedPreferences |

## 4.4 Output

| Kondisi          | Tujuan       |
| ---------------- | ------------ |
| User sudah login | Main Screen (tab Home) |
| User belum login | Login Screen |

---

## 5. Login Flow

## 5.1 Tujuan

Login Flow digunakan agar pengguna dapat masuk ke aplikasi.

Untuk MVP, login dibuat sederhana tanpa backend.

## 5.2 Data Login

Login memvalidasi `username` dan `password` terhadap tabel SQLite `users`. Aplikasi tidak memiliki akun bawaan, sehingga pengguna harus register terlebih dahulu lewat layar Register.

## 5.3 Alur Login Berhasil

```text
Login Screen
    ↓
User mengisi username dan password
    ↓
User menekan tombol Login
    ↓
Form divalidasi
    ↓
Username dan password benar
    ↓
Simpan status login ke SharedPreferences
    ↓
Tampilkan snackbar berhasil
    ↓
Arahkan ke Home Screen
```

## 5.4 Alur Login Gagal

```text
Login Screen
    ↓
User mengisi username dan password
    ↓
User menekan tombol Login
    ↓
Form divalidasi
    ↓
Username atau password salah
    ↓
Tampilkan snackbar error
    ↓
Tetap di Login Screen
```

## 5.5 Validasi Form

| Field    | Validasi           |
| -------- | ------------------ |
| Username | Tidak boleh kosong |
| Password | Tidak boleh kosong |

## 5.6 Output

| Kondisi        | Output                |
| -------------- | --------------------- |
| Login berhasil | Masuk ke Home Screen  |
| Login gagal    | Muncul snackbar error |
| Field kosong   | Muncul pesan validasi |

---

## 5.7 Register Flow

### 5.7.1 Tujuan

Register Flow digunakan agar pengguna dapat membuat akun baru yang disimpan di tabel SQLite `users`.

### 5.7.2 Alur Registrasi

```text
Login Screen
    ↓
User menekan "Belum punya akun? Daftar"
    ↓
Register Screen terbuka
    ↓
User mengisi name, username, password, konfirmasi password
    ↓
Form divalidasi
    ↓
AuthController.registerUser() menyimpan ke tabel users
    ↓
Jika username sudah dipakai → snackbar error
    ↓
Jika berhasil → kembali ke Login Screen
```

### 5.7.3 Validasi Form

| Field    | Validasi                                  |
| -------- | ----------------------------------------- |
| Name     | Tidak boleh kosong                        |
| Username | Tidak boleh kosong, minimal 4 karakter    |
| Password | Tidak boleh kosong, minimal 6 karakter    |
| Confirm  | Sama dengan password                      |

---

## 6. Home Flow

## 6.1 Tujuan

Home Screen digunakan untuk menampilkan daftar ras kucing dari public API dan Cat Fact Card.

## 6.2 Alur Load Data Ras Kucing

```text
Home Screen dibuka
    ↓
CatController memanggil API breed list
    ↓
isLoading = true
    ↓
API mengembalikan data
    ↓
Data disimpan ke list catBreeds
    ↓
Data juga disalin ke filteredCatBreeds
    ↓
isLoading = false
    ↓
ListView menampilkan daftar ras kucing
```

## 6.3 Alur Load Cat Fact

```text
Home Screen dibuka
    ↓
CatController memanggil API cat fact
    ↓
isFactLoading = true
    ↓
API mengembalikan data fact
    ↓
Data disimpan ke catFact
    ↓
isFactLoading = false
    ↓
Cat Fact Card menampilkan fakta kucing
```

## 6.4 Alur Jika API Ras Kucing Gagal

```text
Home Screen dibuka
    ↓
CatController memanggil API
    ↓
API gagal / internet bermasalah
    ↓
isLoading = false
    ↓
Tampilkan snackbar error
    ↓
Tampilkan error state atau list kosong
```

## 6.5 Alur Jika Cat Fact API Gagal

```text
Home Screen dibuka
    ↓
CatController memanggil API cat fact
    ↓
API gagal
    ↓
isFactLoading = false
    ↓
Tampilkan cat fact default
```

## 6.6 Aksi di Home Screen

| Aksi User                | Tujuan                  |
| ------------------------ | ----------------------- |
| Klik cat breed card      | Cat Breed Detail Screen |
| Ketik keyword search     | Mengisi keyword         |
| Tekan tombol search      | Filter data ras kucing  |
| Tekan refresh cat fact   | Mengambil cat fact baru |
| Klik My Cats             | My Cats Screen          |
| Klik Profile             | Profile Screen          |
| Pull refresh jika dibuat | Load ulang data API     |

---

## 7. Search Cat Breed Flow

## 7.1 Tujuan

Search digunakan untuk mencari ras kucing berdasarkan keyword.

Untuk versi sederhana, search dilakukan secara lokal dari list ras kucing yang sudah diambil dari API.

## 7.2 Alur Search

```text
Home Screen
    ↓
User mengetik keyword
    ↓
User menekan tombol search
    ↓
CatController memfilter list catBreeds
    ↓
filteredCatBreeds diperbarui
    ↓
ListView menampilkan hasil pencarian
```

## 7.3 Jika Keyword Kosong

```text
User menekan search dengan keyword kosong
    ↓
filteredCatBreeds diisi ulang dari catBreeds
    ↓
List ras kucing awal ditampilkan
```

## 7.4 Jika Hasil Kosong

```text
Search dijalankan
    ↓
Tidak ada data yang cocok
    ↓
Tampilkan empty state
```

---

## 8. Cat Breed Detail Flow

## 8.1 Tujuan

Cat Breed Detail Screen digunakan untuk melihat informasi ras kucing secara lebih lengkap.

## 8.2 Alur Buka Detail

```text
Home Screen
    ↓
User memilih salah satu cat breed card
    ↓
Navigasi ke Cat Breed Detail Screen
    ↓
Data ras kucing dikirim melalui Get.arguments
    ↓
Detail ras kucing ditampilkan
```

## 8.3 Data yang Ditampilkan

| Data        | Keterangan        |
| ----------- | ----------------- |
| Cat image   | Gambar ras kucing |
| Breed name  | Nama ras kucing   |
| Origin      | Asal ras          |
| Temperament | Karakteristik     |
| Life span   | Umur rata-rata    |
| Weight      | Berat rata-rata   |
| Description | Deskripsi ras     |

---

## 9. Save to My Cats Flow

## 9.1 Tujuan

Pengguna dapat menyimpan ras kucing dari API ke My Cats.

## 9.2 Alur Simpan

```text
Cat Breed Detail Screen
    ↓
User menekan tombol Save to My Cats
    ↓
Data CatBreed dikonversi menjadi MyCat
    ↓
MyCatController memanggil insert SQLite
    ↓
Data tersimpan ke table my_cats
    ↓
Tampilkan snackbar berhasil
```

## 9.3 Mapping Data

| CatBreed      | MyCat               |
| ------------- | ------------------- |
| `breedId`     | `breedId`           |
| `name`        | `breedName`         |
| `name`        | `catName` sementara |
| `origin`      | `origin`            |
| `temperament` | `temperament`       |
| `imageUrl`    | `imageUrl`          |
| `description` | `careNote`          |
| kosong        | `localImagePath`    |
| kosong        | `age`               |
| kosong        | `gender`            |
| kosong        | `groomingNote`      |

## 9.4 Jika Simpan Gagal

```text
User menekan Save to My Cats
    ↓
Insert SQLite gagal
    ↓
Tampilkan snackbar error
```

## 9.5 Output

| Kondisi  | Output                |
| -------- | --------------------- |
| Berhasil | Data masuk ke My Cats |
| Gagal    | Snackbar error        |

---

## 10. My Cats Flow

## 10.1 Tujuan

My Cats Screen menampilkan data kucing yang disimpan di SQLite.

## 10.2 Alur Load My Cats

```text
My Cats Screen dibuka
    ↓
MyCatController mengambil data dari SQLite
    ↓
isLoading = true
    ↓
Data berhasil diambil
    ↓
myCats diperbarui
    ↓
isLoading = false
    ↓
ListView menampilkan data kucing
```

## 10.3 Jika My Cats Kosong

```text
My Cats Screen dibuka
    ↓
SQLite tidak memiliki data
    ↓
Tampilkan empty state
```

## 10.4 Aksi di My Cats

| Aksi User     | Tujuan                                 |
| ------------- | -------------------------------------- |
| Klik Add Cat  | Cat Form Screen mode add               |
| Klik Edit     | Cat Form Screen mode edit              |
| Klik Delete   | Dialog konfirmasi hapus                |
| Klik cat card | Bisa menuju Edit Cat atau Detail lokal |
| Klik Home     | Home Screen                            |
| Klik Profile  | Profile Screen                         |

---

## 11. Add Cat Flow

## 11.1 Tujuan

Add Cat Screen digunakan untuk menambahkan data kucing pribadi secara manual.

## 11.2 Alur Tambah Data Kucing

```text
My Cats Screen
    ↓
User menekan Add Cat
    ↓
Cat Form Screen mode add terbuka
    ↓
User mengisi form
    ↓
User dapat mengambil foto kucing
    ↓
User menekan Save Cat
    ↓
Form divalidasi
    ↓
Data disimpan ke SQLite
    ↓
Snackbar berhasil ditampilkan
    ↓
Kembali ke My Cats Screen
```

## 11.3 Validasi Form

| Field         | Validasi    |
| ------------- | ----------- |
| Cat Name      | Wajib diisi |
| Breed Name    | Wajib diisi |
| Age           | Opsional    |
| Gender        | Opsional    |
| Grooming Note | Opsional    |
| Care Note     | Opsional    |
| Photo         | Opsional    |

## 11.4 Jika Validasi Gagal

```text
User menekan Save Cat
    ↓
Form belum valid
    ↓
Tampilkan pesan validasi pada field yang kosong
    ↓
Tetap di Cat Form Screen
```

---

## 12. Edit Cat Flow

## 12.1 Tujuan

Edit Cat Screen digunakan untuk mengubah data kucing yang sudah tersimpan.

## 12.2 Alur Edit Data Kucing

```text
My Cats Screen
    ↓
User menekan Edit pada salah satu data kucing
    ↓
Cat Form Screen mode edit terbuka
    ↓
Form terisi data lama
    ↓
User mengubah data
    ↓
User dapat mengganti foto
    ↓
User menekan Update Cat
    ↓
Form divalidasi
    ↓
Data SQLite diperbarui
    ↓
Snackbar berhasil ditampilkan
    ↓
Kembali ke My Cats Screen
```

## 12.3 Jika Update Gagal

```text
User menekan Update Cat
    ↓
Update SQLite gagal
    ↓
Tampilkan snackbar error
    ↓
Tetap di Cat Form Screen
```

---

## 13. Delete Cat Flow

## 13.1 Tujuan

Delete Cat Flow digunakan untuk menghapus data kucing dari My Cats.

## 13.2 Alur Delete

```text
My Cats Screen
    ↓
User menekan Delete
    ↓
Dialog konfirmasi tampil
    ↓
Apakah user yakin?
    ├── Tidak → Dialog ditutup, data tidak dihapus
    └── Ya → Data dihapus dari SQLite
            ↓
            Snackbar berhasil ditampilkan
            ↓
            List My Cats diperbarui
```

## 13.3 Dialog

```text
Title: Hapus Data Kucing
Message: Apakah kamu yakin ingin menghapus data kucing ini?
Button: Batal, Hapus
```

---

## 14. Camera Flow

## 14.1 Tujuan

Camera digunakan untuk mengambil foto kucing pribadi.

## 14.2 Alur Ambil Foto

```text
Cat Form Screen
    ↓
User menekan area foto atau tombol kamera
    ↓
ImagePicker membuka kamera
    ↓
User mengambil foto
    ↓
Path foto disimpan ke state imagePath
    ↓
Preview foto ditampilkan di form
    ↓
Saat form disimpan, path foto masuk ke SQLite
```

## 14.3 Jika Kamera Gagal

```text
User membuka kamera
    ↓
Kamera gagal / user batal
    ↓
Tampilkan snackbar jika diperlukan
    ↓
Tetap di form
```

---

## 15. Profile Flow

## 15.1 Tujuan

Profile Screen digunakan untuk menampilkan informasi user sederhana dan tombol logout.

## 15.2 Alur Buka Profile

```text
Home Screen / My Cats Screen
    ↓
User menekan Profile
    ↓
Profile Screen terbuka
    ↓
Tampilkan username dan informasi aplikasi
```

## 15.3 Data yang Ditampilkan

| Data            | Keterangan             |
| --------------- | ---------------------- |
| Username        | `currentUsername` (dinamis, hasil register/login) |
| Role / Subtitle | CatPedia User          |
| Saved Cats      | Jumlah data di My Cats |
| App Version     | 1.0.0                  |

---

## 16. Logout Flow

## 16.1 Tujuan

Logout digunakan untuk keluar dari aplikasi.

## 16.2 Alur Logout

```text
Profile Screen
    ↓
User menekan Logout
    ↓
Dialog konfirmasi tampil
    ↓
Apakah user yakin logout?
    ├── Tidak → Dialog ditutup
    └── Ya → Hapus status login dari SharedPreferences
            ↓
            Arahkan ke Login Screen
```

## 16.3 Output

| Kondisi           | Output                       |
| ----------------- | ---------------------------- |
| Logout berhasil   | User kembali ke Login Screen |
| Logout dibatalkan | User tetap di Profile Screen |

---

## 17. Empty State Flow

## 17.1 Kondisi Empty State

Empty state muncul ketika data kosong.

Contoh kondisi:

1. My Cats belum memiliki data.
2. Search ras kucing tidak menemukan hasil.
3. API berhasil dipanggil tetapi data kosong.

## 17.2 Tampilan Empty State

```text
Icon: Cat / empty box
Title: No cats yet
Message: Your cat list is still empty. Add your first cat to get started.
Button: Add Cat
```

## 17.3 Aksi Empty State

| Lokasi        | Aksi                                           |
| ------------- | ---------------------------------------------- |
| My Cats       | Tombol Add Cat menuju Cat Form Screen mode add |
| Search Result | Tombol Clear Search atau kembali ke list awal  |

---

## 18. Error State Flow

## 18.1 Kondisi Error State

Error state muncul ketika terjadi kesalahan.

Contoh kondisi:

1. Internet bermasalah.
2. API gagal diakses.
3. API key salah.
4. SQLite gagal mengambil data.

## 18.2 Tampilan Error State

```text
Icon: Warning / wifi off
Title: Something went wrong
Message: Failed to load cat data. Please check your connection and try again.
Button: Try Again
```

## 18.3 Aksi Error State

| Lokasi           | Aksi                                            |
| ---------------- | ----------------------------------------------- |
| Home Screen      | Try Again memanggil ulang API                   |
| Cat Breed Detail | Try Again kembali ke Home atau memuat data lagi |
| My Cats          | Try Again membaca ulang SQLite                  |

---

## 19. Bottom Navigation Flow

Aplikasi dapat menggunakan BottomNavigationBar sederhana.

Menu:

| Menu    | Screen         |
| ------- | -------------- |
| Home    | Home Screen    |
| My Cats | My Cats Screen |
| Profile | Profile Screen |

Alur:

```text
Home ↔ My Cats ↔ Profile
```

Catatan:

Bottom navigation tidak wajib dibuat terlalu kompleks. Jika ingin lebih sederhana, My Cats dan Profile juga bisa dibuka melalui AppBar icon atau button. Pada implementasi saat ini, bottom navigation sudah dijalankan melalui `MainScreen` (Home, My Cats, Profile).

---

## 20. GetX Navigation

Navigasi menggunakan GetX.

Contoh alur navigation:

```text
Get.to(() => DetailScreen())
Get.to(() => MyCatsScreen())
Get.to(() => CatFormScreen())
Get.back()
Get.offAll(() => LoginScreen())
```

Aturan:

1. Gunakan `Get.to()` untuk berpindah ke screen baru.
2. Gunakan `Get.back()` untuk kembali.
3. Gunakan `Get.offAll()` setelah logout agar user tidak bisa kembali ke Home menggunakan tombol back.
4. Gunakan `Get.snackbar()` untuk pesan berhasil atau gagal.
5. Gunakan `Get.dialog()` untuk konfirmasi.
6. Jangan membuat navigation system terlalu kompleks.

---

## 21. Ringkasan Alur Lengkap

```text
Splash Screen
    ↓
Cek Login
    ├── Belum Login
    │       ↓
    │   Login Screen
    │       ↓ (atau Register Screen untuk akun baru)
    │   Main Screen (tab Home)
    │
    └── Sudah Login
            ↓
        Main Screen (tab Home)
            ├── Search Cat Breed
            ├── Refresh Cat Fact
            ├── Cat Breed Detail
            │       └── Save to My Cats
            │
            ├── My Cats
            │       ├── Add Cat
            │       ├── Edit Cat
            │       └── Delete Cat
            │
            └── Profile
                    └── Logout
                            ↓
                        Login Screen
```

---

## 22. Kesimpulan

User flow CatPedia dibuat sederhana agar mudah diimplementasikan menggunakan Flutter dan GetX. Alur utama aplikasi dimulai dari Splash Screen, Login Screen, Home Screen, Cat Breed Detail Screen, My Cats, Cat Form CRUD, kamera, Profile, dan Logout.

Dengan user flow ini, proses implementasi screen dan controller menjadi lebih jelas serta tetap sesuai dengan scope project mata kuliah.

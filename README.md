# CatPedia

CatPedia adalah aplikasi mobile berbasis Flutter untuk menampilkan informasi ras kucing, fakta kucing, dan mengelola data kucing pribadi secara lokal menggunakan SQLite.

## Fitur

- Login sederhana
- Register akun baru (SQLite)
- Splash screen
- Daftar ras kucing dari TheCatAPI
- Search ras kucing
- Detail ras kucing
- Cat Fact Card
- Simpan ras kucing ke My Cats
- Tambah data kucing pribadi
- Edit data kucing
- Hapus data kucing
- Ambil foto kucing menggunakan kamera
- Profile sederhana
- Logout

## Teknologi

- Flutter
- Dart
- GetX
- REST API
- SQLite
- SharedPreferences
- Image Picker

## Package

- get
- http
- sqflite
- path
- path_provider
- image_picker
- shared_preferences
- intl
- cached_network_image

## Struktur Folder

```text
lib/
  main.dart
  model/
    cat_breed.dart
    my_cat.dart
    user.dart
  controller/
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
  utils/
```

## Public API

Aplikasi menggunakan TheCatAPI untuk data ras kucing.

Base URL:

```text
https://api.thecatapi.com
```

Endpoint:

```text
GET /v1/breeds
```

Aplikasi juga menggunakan CatFact Ninja untuk fakta kucing.

Base URL:

```text
https://catfact.ninja
```

Endpoint:

```text
GET /fact
```

## Akun & Login

Login menggunakan akun yang didaftarkan sendiri melalui fitur **Register** (disimpan di tabel SQLite `users`). Aplikasi **tidak memiliki akun bawaan**; pengguna harus register terlebih dahulu sebelum bisa login.

```text
Register: name, username (min 4 karakter), password (min 6 karakter)
Login: username & password divalidasi terhadap tabel users di SQLite
```

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Catatan Security REST API

API key disimpan pada file:

```text
lib/utils/constants.dart
```

API key tidak ditampilkan di UI dan tidak dicetak di console.

## Manual Testing

- [ ] Aplikasi dapat dibuka
- [ ] Splash screen berjalan
- [ ] Register akun baru berhasil
- [ ] Login berhasil dengan username dan password terdaftar
- [ ] Login gagal dengan username atau password salah
- [ ] Home menampilkan daftar ras kucing
- [ ] Search ras kucing berjalan
- [ ] Detail ras kucing tampil
- [ ] Cat fact tampil
- [ ] Save to My Cats berhasil
- [ ] My Cats menampilkan data SQLite
- [ ] Add Cat berhasil
- [ ] Edit Cat berhasil
- [ ] Delete Cat berhasil
- [ ] Kamera berhasil mengambil foto
- [ ] Foto tampil di My Cats
- [ ] Profile tampil
- [ ] Logout berhasil

## Demo Checklist

```text
1. Open app
2. Splash appears
3. Register a new account
4. Login with the registered account
5. Home loads cat breeds
5. Search cat breed
6. Open cat detail
7. Save to My Cats
8. Open My Cats
9. Add Cat manually
10. Take photo
11. Edit Cat
12. Delete Cat
13. Open Profile
14. Logout
```

## Tentang Project

Project ini dibuat untuk kebutuhan pembelajaran Flutter dengan pendekatan MVC sederhana menggunakan GetX, REST API, SQLite, dan kamera.

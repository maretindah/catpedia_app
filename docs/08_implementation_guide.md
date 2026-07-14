# Implementation Guide - CatPedia

## 1. Ringkasan

Dokumen ini adalah panduan implementasi coding untuk project **CatPedia**.

CatPedia adalah aplikasi mobile berbasis Flutter untuk menampilkan informasi ras kucing dari public API, menampilkan fakta kucing, serta mengelola data kucing pribadi menggunakan SQLite.

Panduan ini dibuat agar proses pengembangan aplikasi tetap sederhana, rapi, dan sesuai dengan aturan di `AGENTS.md`.

Project ini menggunakan:

- Flutter
- Dart
- GetX
- REST API
- SQLite
- Image Picker
- SharedPreferences

Project tidak menggunakan arsitektur kompleks seperti Clean Architecture, Repository Pattern, BLoC, Riverpod, Firebase, code generation, atau layer tambahan yang tidak diajarkan.

---

## 2. Prinsip Implementasi

Selama implementasi, ikuti prinsip berikut:

1. Kode harus sederhana dan mudah dibaca.
2. Gunakan GetX untuk state management dan navigation.
3. Gunakan MVC sederhana.
4. Jangan membuat folder `repository/`, `usecase/`, `services/`, atau `bloc/`.
5. Model menggunakan `fromMap()` dan `toMap()` manual.
6. State menggunakan `.obs`.
7. UI menggunakan `Obx()` untuk membaca state.
8. Form menggunakan `GlobalKey<FormState>`.
9. Error handling cukup menggunakan try-catch sederhana.
10. Gunakan `Get.snackbar()` untuk pesan berhasil atau gagal.
11. Gunakan `Get.dialog()` untuk konfirmasi delete dan logout.
12. Jangan overengineering.

---

## 3. Urutan Dokumentasi yang Harus Dibaca

Sebelum coding, baca dokumen dalam urutan berikut:

```text id="apzcop"
docs/01_prd.md
docs/02_mvp.md
docs/03_features.md
docs/04_api_database.md
docs/05_project_plan.md
docs/06_user_flow.md
docs/07_screen_list.md
docs/08_implementation_guide.md
```

Gunakan referensi UI dari:

```text id="xmotsd"
docs/ui-reference/01_login_home_cat_detail.png
docs/ui-reference/02_my_cats_add_cat_edit_cat.png
docs/ui-reference/03_splash_profile_empty_error_states.png
```

---

## 4. Package yang Digunakan

Package yang digunakan dalam project:

```bash id="2jspdv"
flutter pub add get http sqflite path path_provider image_picker shared_preferences intl cached_network_image
```

Keterangan package:

| Package                | Fungsi                                         |
| ---------------------- | ---------------------------------------------- |
| `get`                  | Navigation, state management, snackbar, dialog |
| `http`                 | Mengambil data dari REST API                   |
| `sqflite`              | Database SQLite                                |
| `path`                 | Mengatur path database SQLite                  |
| `path_provider`        | Menentukan lokasi database SQLite              |
| `image_picker`         | Mengambil foto kucing                          |
| `shared_preferences`   | Menyimpan status login                         |
| `intl`                 | Format tanggal                                 |
| `cached_network_image` | Menampilkan gambar dari URL                    |

Catatan:

- Jangan menambahkan package baru tanpa kebutuhan jelas.
- Jangan menggunakan Dio, Provider, Riverpod, BLoC, Firebase, Hive, atau Drift.
- Jika package tambahan benar-benar dibutuhkan, tanyakan dulu.

---

## 5. Struktur Folder Final

Gunakan struktur folder berikut:

```text id="a32mmd"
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

Jangan membuat folder berikut:

```text id="68r7ba"
repository/
usecase/
services/
bloc/
```

Catatan:

- Folder `provider/` hanya digunakan untuk database provider SQLite.
- State management tetap menggunakan GetX di folder `controller/`.

---

## 6. Urutan Implementasi Coding

Implementasi sebaiknya dilakukan bertahap agar mudah dicek.

Urutan pengerjaan yang disarankan:

1. Setup package.
2. Buat folder project.
3. Buat `utils/constants.dart`.
4. Buat model `cat_breed.dart`.
5. Buat model `my_cat.dart`.
6. Buat `main.dart` dengan `GetMaterialApp`.
7. Buat `auth_controller.dart`.
8. Buat `splash_screen.dart`.
9. Buat `login_screen.dart`.
10. Buat `home_screen.dart` dengan data dummy.
11. Buat `detail_screen.dart`.
12. Buat navigation antar screen.
13. Buat `cat_controller.dart` untuk REST API.
14. Hubungkan Home Screen ke API.
15. Buat Cat Fact Card.
16. Buat `database_provider.dart`.
17. Buat `my_cat_dataaccess.dart`.
18. Buat `my_cat_controller.dart`.
19. Buat `my_cats_screen.dart`.
20. Buat `cat_form_screen.dart`.
21. Implementasi CRUD SQLite.
22. Implementasi kamera dengan `image_picker`.
23. Buat `profile_screen.dart`.
24. Implementasi logout.
25. Rapikan UI sesuai referensi gambar.
26. Testing manual.

---

## 7. File `constants.dart`

File:

```text id="uzz0bu"
lib/utils/constants.dart
```

Fungsi:

1. Menyimpan base URL.
2. Menyimpan API key.
3. Menyimpan warna utama jika dibutuhkan.
4. Menyimpan teks default jika dibutuhkan.

Isi minimal:

```dart id="deot6f"
import 'package:flutter/material.dart';

const String appName = "CatPedia";
const String appVersion = "1.0.0";

const String catBaseUrl = "https://api.thecatapi.com";
const String catApiKey = "ISI_API_KEY_KAMU";

const String catFactBaseUrl = "https://catfact.ninja";
const String catImageBaseUrl = "https://cdn2.thecatapi.com/images";

const Color primaryColor = Color(0xFF6D4C41);
const Color secondaryColor = Color(0xFFFFA726);
const Color backgroundColor = Color(0xFFFFFBF7);
const Color textColor = Color(0xFF263238);
const Color subTextColor = Color(0xFF757575);

const String defaultCatFact =
    "Cats are unique animals with different personalities.";
```

Catatan:

- Jangan menulis API key langsung di screen.
- API key cukup diletakkan di satu file ini.
- Untuk project kuliah, cara ini sudah cukup sederhana.
- Jika belum punya API key TheCatAPI, tetap siapkan variabel `catApiKey`.

---

## 8. Implementasi `main.dart`

File:

```text id="v5duv9"
lib/main.dart
```

Gunakan `GetMaterialApp`.

Konsep isi:

```dart id="ry78f0"
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:catpedia_app/controller/auth_controller.dart';
import 'package:catpedia_app/controller/cat_controller.dart';
import 'package:catpedia_app/controller/my_cat_controller.dart';
import 'package:catpedia_app/screen/splash_screen.dart';
import 'package:catpedia_app/utils/constants.dart';

void main() {
  Get.put(AuthController());
  Get.put(CatController());
  Get.put(MyCatController());
  runApp(const CatPediaApp());
}

class CatPediaApp extends StatelessWidget {
  const CatPediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
```

Catatan:

- Gunakan `GetMaterialApp`, bukan `MaterialApp`.
- Jangan membuat routing kompleks dulu.
- Untuk project sederhana, `Get.to()` langsung cukup.
- Sesuaikan nama package import dengan nama folder project Flutter kamu.
- Di `main()`, lakukan `Get.put()` untuk `AuthController`, `CatController`, dan `MyCatController`.
- `AuthController.checkLoginStatus()` mengarahkan pengguna ke `MainScreen` (tab Home) bila sudah login, atau ke `LoginScreen` bila belum.

---

## 9. Model `CatBreed`

File:

```text id="53rydh"
lib/model/cat_breed.dart
```

Fungsi:

Model untuk data ras kucing dari API.

Field minimal:

```text id="d1nvq0"
breedId
name
origin
temperament
lifeSpan
weight
description
referenceImageId
imageUrl
```

Aturan:

1. Field public.
2. Tidak perlu immutable.
3. Tidak perlu `copyWith`.
4. Gunakan `fromMap()` manual.
5. Gunakan default value jika data API kosong.

Contoh konsep:

```dart id="rwfugx"
class CatBreed {
  String breedId;
  String name;
  String origin;
  String temperament;
  String lifeSpan;
  String weight;
  String description;
  String referenceImageId;
  String imageUrl;

  CatBreed({
    required this.breedId,
    required this.name,
    required this.origin,
    required this.temperament,
    required this.lifeSpan,
    required this.weight,
    required this.description,
    required this.referenceImageId,
    required this.imageUrl,
  });

  factory CatBreed.fromMap(Map<String, dynamic> map) {
    String weightText = "";

    if (map["weight"] != null && map["weight"]["metric"] != null) {
      weightText = map["weight"]["metric"].toString();
    }

    return CatBreed(
      breedId: map["id"] ?? "",
      name: map["name"] ?? "Ras kucing tanpa nama",
      origin: map["origin"] ?? "Data origin tidak tersedia",
      temperament: map["temperament"] ?? "Data temperament tidak tersedia",
      lifeSpan: map["life_span"] ?? "Data life span tidak tersedia",
      weight: weightText.isEmpty ? "Data weight tidak tersedia" : weightText,
      description: map["description"] ?? "Data deskripsi tidak tersedia",
      referenceImageId: map["reference_image_id"] ?? "",
      imageUrl: map["image_url"] ?? "",
    );
  }

  Map<String, dynamic> toMap() => {
    "breedId": breedId,
    "name": name,
    "origin": origin,
    "temperament": temperament,
    "lifeSpan": lifeSpan,
    "weight": weight,
    "description": description,
    "referenceImageId": referenceImageId,
    "imageUrl": imageUrl,
  };
}
```

Catatan:

- TheCatAPI breed list biasanya tidak langsung punya `image_url`.
- `imageUrl` dibentuk dari `reference_image_id` digabung dengan `catImageBaseUrl` (misal `https://cdn2.thecatapi.com/images/{id}.jpg`); tidak perlu request terpisah ke endpoint image search.
- Jika `reference_image_id` kosong, `imageUrl` dibiarkan kosong dan UI menampilkan placeholder.

---

## 10. Model `MyCat`

File:

```text id="9542up"
lib/model/my_cat.dart
```

Fungsi:

Model untuk data kucing yang disimpan ke SQLite.

Field minimal:

```text id="zegcsm"
id
breedId
catName
breedName
origin
temperament
imageUrl
localImagePath
age
gender
groomingNote
careNote
createdAt
```

Contoh konsep:

```dart id="f5do4r"
class MyCat {
  int? id;
  String breedId;
  String catName;
  String breedName;
  String origin;
  String temperament;
  String imageUrl;
  String localImagePath;
  String age;
  String gender;
  String groomingNote;
  String careNote;
  String createdAt;

  MyCat({
    this.id,
    required this.breedId,
    required this.catName,
    required this.breedName,
    required this.origin,
    required this.temperament,
    required this.imageUrl,
    required this.localImagePath,
    required this.age,
    required this.gender,
    required this.groomingNote,
    required this.careNote,
    required this.createdAt,
  });

  factory MyCat.fromMap(Map<String, dynamic> map) => MyCat(
    id: map["id"],
    breedId: map["breed_id"] ?? "",
    catName: map["cat_name"] ?? "",
    breedName: map["breed_name"] ?? "",
    origin: map["origin"] ?? "",
    temperament: map["temperament"] ?? "",
    imageUrl: map["image_url"] ?? "",
    localImagePath: map["local_image_path"] ?? "",
    age: map["age"] ?? "",
    gender: map["gender"] ?? "",
    groomingNote: map["grooming_note"] ?? "",
    careNote: map["care_note"] ?? "",
    createdAt: map["created_at"] ?? "",
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "breed_id": breedId,
    "cat_name": catName,
    "breed_name": breedName,
    "origin": origin,
    "temperament": temperament,
    "image_url": imageUrl,
    "local_image_path": localImagePath,
    "age": age,
    "gender": gender,
    "grooming_note": groomingNote,
    "care_note": careNote,
    "created_at": createdAt,
  };
}
```

Catatan:

- Jika insert data baru, `id` boleh null.
- Jika error karena id null saat insert, hapus `id` dari map sebelum insert.
- `age` dibuat String agar mudah untuk form beginner.

---

## 11. Auth Controller

File:

```text id="p9hdle"
lib/controller/auth_controller.dart
```

Fungsi:

1. Mengecek status login.
2. Login sederhana.
3. Logout.
4. Menyimpan status login ke SharedPreferences.

State:

```text id="ypqpzg"
isLoading
isLoggedIn
currentUsername
currentName
```

Data login:

Login memvalidasi `username` dan `password` terhadap tabel SQLite `users`. Aplikasi tidak memiliki akun bawaan, sehingga pengguna harus register terlebih dahulu lewat `RegisterScreen`.

Method yang dibutuhkan:

| Method               | Fungsi                   |
| -------------------- | ------------------------ |
| `checkLoginStatus()` | Mengecek status login    |
| `registerUser()`     | Registrasi user ke SQLite |
| `login()`            | Login via tabel users    |
| `logout()`           | Logout                   |
| `showLogoutDialog()` | Dialog konfirmasi logout |

Konsep implementasi:

```dart id="rlbwvg"
class AuthController extends GetxController {
  var isLoading = false.obs;
  var isLoggedIn = false.obs;
  var currentUsername = "".obs;
  var currentName = "".obs;

  Future<void> checkLoginStatus() async {}

  Future<void> registerUser(String name, String username, String password) async {}

  Future<void> login(String username, String password) async {}

  Future<void> logout() async {}

  void showLogoutDialog() {}
}
```

Catatan:

- Gunakan SharedPreferences.
- Setelah login berhasil, gunakan `Get.offAll(() => const MainScreen())`.
- Setelah logout, gunakan `Get.offAll(() => const LoginScreen())`.
- Gunakan `Get.snackbar()` untuk pesan.

---

## 12. Cat Controller

File:

```text id="i6g1lm"
lib/controller/cat_controller.dart
```

Fungsi:

1. Mengambil daftar ras kucing dari TheCatAPI.
2. Mengambil gambar kucing berdasarkan breed jika memungkinkan.
3. Search ras kucing secara lokal.
4. Mengambil cat fact.
5. Menyimpan data selected breed.
6. Mengatur loading.

State:

```text id="clmbtm"
catBreeds
filteredCatBreeds
selectedCatBreed
catFact
isLoading
isFactLoading
```

Method yang dibutuhkan:

| Method                            | Fungsi                                |
| --------------------------------- | ------------------------------------- |
| `fetchCatBreeds()`                | Mengambil list ras kucing             |
| `searchCatBreeds(String keyword)` | Search lokal ras kucing               |
| `clearSearch()`                   | Menghapus search dan memuat list awal |
| `fetchCatFact()`                  | Mengambil fakta kucing                |

Konsep:

```dart id="wufr76"
class CatController extends GetxController {
  var catBreeds = <CatBreed>[].obs;
  var filteredCatBreeds = <CatBreed>[].obs;
  var selectedCatBreed = Rxn<CatBreed>();
  var catFact = defaultCatFact.obs;
  var isLoading = false.obs;
  var isFactLoading = false.obs;

  Future<void> fetchCatBreeds() async {}

  void searchCatBreeds(String keyword) {}

  void clearSearch() {}

  Future<void> fetchCatFact() async {}
}
```

Catatan:

- Gunakan package `http`.
- Gunakan `jsonDecode`.
- Gunakan try-catch.
- Jangan menggunakan Dio.
- Jika gagal, tampilkan `Get.snackbar()`.
- Cat fact gagal cukup gunakan `defaultCatFact`.

---

## 13. Database Provider

File:

```text id="3ksuyv"
lib/provider/database_provider.dart
```

Fungsi:

1. Membuka database SQLite.
2. Membuat database jika belum ada.
3. Membuat table `my_cats`.

Database:

```text id="87l1pc"
catpedia.db
```

Table:

```text id="u9600z"
my_cats
```

SQL create table:

```sql id="a9vj6e"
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

Catatan:

- Gunakan singleton sederhana.
- Gunakan `sqflite`.
- Gunakan `path`.
- Gunakan `path_provider`.
- Jangan membuat database logic di screen.

Catatan database versi 2: selain tabel `my_cats`, provider juga membuat tabel `users` untuk menyimpan akun hasil registrasi (field: `id`, `name`, `username` UNIQUE, `password`, `created_at`).

---

## 13.1 User Model & User DataAccess

File:

```text
lib/model/user.dart
lib/dataaccess/user_dataaccess.dart
```

Model `User` menyimpan akun pengguna (field: `id`, `name`, `username`, `password`, `createdAt`). `UserDataAccess` menyediakan fungsi untuk tabel `users`:

| Method                | Fungsi                                 |
| --------------------- | -------------------------------------- |
| `insertUser()`        | Menyisipkan akun baru                  |
| `getUserByUsername()` | Mengambil user berdasarkan username    |
| `loginUser()`         | Validasi username & password saat login |
| `isUsernameExists()`  | Mengecek ketersediaan username         |

`AuthController.registerUser()` dan `login()` memanggil `UserDataAccess` tersebut.

---

## 14. My Cat DataAccess

File:

```text id="fpjw15"
lib/dataaccess/my_cat_dataaccess.dart
```

Fungsi:

CRUD SQLite untuk table `my_cats`.

Method yang dibutuhkan:

| Method                 | Fungsi                    |
| ---------------------- | ------------------------- |
| `insertCat(MyCat cat)` | Insert data               |
| `getAllCats()`         | Ambil semua data          |
| `getCatById(int id)`   | Ambil data berdasarkan ID |
| `updateCat(MyCat cat)` | Update data               |
| `deleteCat(int id)`    | Delete data               |

Catatan:

- DataAccess hanya untuk query SQLite.
- Jangan menaruh UI logic di DataAccess.
- Jangan menaruh snackbar di DataAccess jika ingin lebih rapi.
- Snackbar cukup dari controller.
- Saat insert data baru, hapus `id` dari map jika nilainya null.

---

## 15. My Cat Controller

File:

```text id="ukd7y3"
lib/controller/my_cat_controller.dart
```

Fungsi:

1. Mengambil data My Cats.
2. Insert data kucing.
3. Update data kucing.
4. Delete data kucing.
5. Ambil foto dari kamera.
6. Mengatur state form.

State:

```text id="ssde6q"
myCats
isLoading
imagePath
```

Method yang dibutuhkan:

| Method                        | Fungsi                         |
| ----------------------------- | ------------------------------ |
| `loadCats()`                  | Ambil data SQLite              |
| `addCat(MyCat cat)`           | Insert data kucing             |
| `updateCat(MyCat cat)`        | Update data kucing             |
| `deleteCat(int id)`           | Delete data kucing             |
| `pickImageFromCamera()`       | Ambil foto dari kamera         |
| `clearImage()`                | Reset image path               |
| `setImagePath(String path)`   | Set image path untuk edit mode |
| `showDeleteDialog(MyCat cat)` | Konfirmasi hapus               |

Catatan:

- Gunakan `ImagePicker`.
- Simpan path gambar ke `imagePath`.
- Setelah insert/update/delete, panggil ulang `loadCats()`.
- Gunakan `Get.snackbar()` untuk pesan.

---

## 16. Screen Implementation Order

Implementasi screen sebaiknya dilakukan urut seperti ini:

```text id="36zgt0"
1. splash_screen.dart
2. login_screen.dart
3. register_screen.dart
4. main_screen.dart
5. home_screen.dart
6. detail_screen.dart
7. my_cats_screen.dart
8. cat_form_screen.dart
9. profile_screen.dart
```

Alasan:

1. Splash dan login menentukan alur awal.
2. Home dan detail menguji REST API.
3. My Cats dan form menguji SQLite CRUD.
4. Profile menyelesaikan logout.

---

## 17. Splash Screen Implementation

File:

```text id="3gtq47"
lib/screen/splash_screen.dart
```

Tugas:

1. Tampilkan logo cat/pets.
2. Tampilkan nama CatPedia.
3. Tampilkan loading.
4. Panggil `AuthController.checkLoginStatus()`.
5. Arahkan ke Login atau Home.

Catatan:

- Gunakan `Get.put(AuthController())`.
- Gunakan `Get.offAll()`.
- Tidak perlu animasi kompleks.

---

## 18. Login Screen Implementation

File:

```text id="93qswj"
lib/screen/login_screen.dart
```

Tugas:

1. Buat form login.
2. Buat input username.
3. Buat input password.
4. Validasi input.
5. Panggil `AuthController.login()`.
6. Navigasi ke Home jika berhasil.

Komponen:

```text id="gyx20x"
Scaffold
SingleChildScrollView
Form
TextFormField
ElevatedButton
```

Catatan:

- Password gunakan `obscureText: true`.
- Gunakan desain dari `01_login_home_cat_detail.png`.
- Dari Login terdapat tautan ke `RegisterScreen` (`Get.to(() => const RegisterScreen())`) untuk membuat akun baru.

---

## 19. Home Screen Implementation

File:

```text id="mkbc8x"
lib/screen/home_screen.dart
```

Tugas:

1. Tampilkan AppBar CatPedia.
2. Tampilkan search bar.
3. Tampilkan Cat Fact Card.
4. Tampilkan list ras kucing.
5. Tampilkan loading.
6. Tampilkan empty state jika data kosong.
7. Navigasi ke Detail Screen saat card diklik.
8. Navigasi ke My Cats.
9. Navigasi ke Profile.

Komponen:

```text id="09fwrs"
Scaffold
AppBar
TextField
Card
ListView.builder
CachedNetworkImage
BottomNavigationBar
```

Catatan:

- Gunakan `CatController`.
- Gunakan `Obx()`.
- Data awal dari `fetchCatBreeds()`.
- Cat fact dari `fetchCatFact()`.
- Search cukup lokal, tidak harus real-time.

---

## 20. Detail Screen Implementation

File:

```text id="t6ok6a"
lib/screen/detail_screen.dart
```

Tugas:

1. Tampilkan gambar besar kucing.
2. Tampilkan nama ras kucing.
3. Tampilkan origin.
4. Tampilkan temperament.
5. Tampilkan life span.
6. Tampilkan weight.
7. Tampilkan description.
8. Buat tombol Save to My Cats.
9. Simpan data ke SQLite melalui `MyCatController`.

Catatan:

- Data cat breed dapat diterima dari `Get.arguments`.
- Tombol Save mengonversi `CatBreed` menjadi `MyCat`.
- Gunakan desain dari `01_login_home_cat_detail.png`.

---

## 21. My Cats Screen Implementation

File:

```text id="frj5pe"
lib/screen/my_cats_screen.dart
```

Tugas:

1. Load data SQLite.
2. Tampilkan list My Cats.
3. Tampilkan empty state jika kosong.
4. Tombol add cat.
5. Tombol edit.
6. Tombol delete.
7. Bottom navigation atau AppBar action.

Catatan:

- Gunakan `MyCatController`.
- Gunakan `Obx()`.
- Untuk gambar:
  1. Jika `localImagePath` ada, gunakan `Image.file`.
  2. Jika tidak ada tetapi `imageUrl` ada, gunakan `CachedNetworkImage`.
  3. Jika kosong, tampilkan placeholder.

---

## 22. Cat Form Screen Implementation

File:

```text id="6aqyv0"
lib/screen/cat_form_screen.dart
```

Tugas:

1. Bisa digunakan untuk Add dan Edit.
2. Jika mode Add, form kosong.
3. Jika mode Edit, form terisi data lama.
4. User bisa ambil foto.
5. Save insert data ke SQLite.
6. Update mengubah data SQLite.

Parameter yang dapat dikirim lewat `Get.arguments`:

```text id="r5rp07"
mode: add / edit
cat: MyCat
```

Field form:

```text id="ua85yj"
Cat Name
Breed Name
Age
Gender
Grooming Note
Care Note
Photo
```

Validasi:

1. Cat Name wajib.
2. Breed Name wajib.

Catatan:

- Gunakan `GlobalKey<FormState>`.
- Gunakan `TextEditingController`.
- Gunakan `SingleChildScrollView`.
- Gunakan desain dari `02_my_cats_add_cat_edit_cat.png`.

---

## 23. Profile Screen Implementation

File:

```text id="i1qfup"
lib/screen/profile_screen.dart
```

Tugas:

1. Tampilkan username dari `currentUsername` (dinamis, hasil register/login).
2. Tampilkan subtitle `CatPedia User`.
3. Tampilkan jumlah kucing tersimpan.
4. Tampilkan app version `1.0.0`.
5. Tampilkan tombol logout.
6. Logout menggunakan dialog konfirmasi.

Catatan:

- Tidak perlu edit profile.
- Tidak perlu upload avatar.
- Gunakan desain dari `03_splash_profile_empty_error_states.png`.

---

## 24. Empty State dan Error State

Empty state dan error state bisa dibuat langsung di screen masing-masing atau dibuat sebagai widget kecil jika ingin rapi.

Jika membuat widget, cukup letakkan di screen terkait atau buat file sederhana di folder `screen/` jika benar-benar dibutuhkan.

Jangan membuat folder baru jika tidak diperlukan.

Empty state digunakan saat:

1. My Cats kosong.
2. Search tidak menemukan hasil.

Error state digunakan saat:

1. API gagal.
2. SQLite gagal.
3. Data detail gagal dimuat.

Contoh teks empty state:

```text id="44ig36"
No cats yet
Your cat list is still empty. Add your first cat to get started.
```

Contoh teks error state:

```text id="ybilqp"
Something went wrong
Failed to load cat data. Please check your connection and try again.
```

---

## 25. Navigation Guide

Gunakan GetX navigation.

Contoh:

```dart id="bb5zuf"
Get.to(() => const MyCatsScreen());
Get.to(() => DetailScreen(), arguments: catBreed);
Get.to(() => const CatFormScreen(), arguments: {"mode": "add"});
Get.back();
Get.offAll(() => const LoginScreen());
```

Aturan:

1. `Get.to()` untuk pindah halaman biasa.
2. `Get.back()` untuk kembali.
3. `Get.offAll()` untuk login/logout agar stack halaman dibersihkan.
4. Jangan membuat route management kompleks dulu.

---

## 26. Snackbar dan Dialog

Gunakan `Get.snackbar()` untuk pesan.

Contoh pesan sukses:

```text id="np57xk"
Berhasil
Data kucing berhasil disimpan
```

Contoh pesan error:

```text id="sfafhz"
Gagal
Gagal mengambil data ras kucing
```

Gunakan `Get.dialog()` untuk:

1. Konfirmasi hapus data kucing.
2. Konfirmasi logout.

Dialog delete:

```text id="kk6y69"
Title: Hapus Data Kucing
Message: Apakah kamu yakin ingin menghapus data kucing ini?
Button: Batal, Hapus
```

Dialog logout:

```text id="pd55fl"
Title: Logout
Message: Apakah kamu yakin ingin keluar?
Button: Batal, Logout
```

---

## 27. REST API Implementation Notes

Endpoint yang digunakan:

```text id="1dtnb0"
GET /v1/breeds
GET /v1/images/search?breed_ids=BREED_ID
GET /fact
```

Base URL:

```text id="il0256"
https://api.thecatapi.com
https://catfact.ninja
```

Hal yang perlu diperhatikan:

1. Response breed list berupa list.
2. `weight` berisi object dengan field `metric`.
3. `reference_image_id` bisa kosong.
4. Image URL pada implementasi ini dibentuk dari `reference_image_id` + `catImageBaseUrl`, bukan request terpisah ke endpoint image search.
5. Cat fact bisa gagal, jadi sediakan default fact.
6. Gunakan default text jika data kosong.

Jangan langsung percaya semua field API selalu ada.

---

## 28. SQLite Implementation Notes

Database:

```text id="p4o2gh"
catpedia.db
```

Table:

```text id="ndv5jk"
my_cats
```

Saat insert data baru:

1. `id` boleh null.
2. `breed_id` boleh kosong.
3. `local_image_path` boleh kosong.
4. `image_url` boleh kosong.
5. `age` dan `gender` boleh kosong.

Setelah insert/update/delete:

1. Panggil ulang `loadCats()`.
2. Tampilkan snackbar.
3. Kembali ke My Cats jika dari form.

---

## 29. Camera Implementation Notes

Gunakan package:

```text id="dgmh94"
image_picker
```

Flow:

```text id="m6vjjj"
User klik tombol kamera
    ↓
ImagePicker membuka kamera
    ↓
User mengambil foto
    ↓
Path foto disimpan ke imagePath
    ↓
Preview foto ditampilkan
    ↓
Saat save, path disimpan ke SQLite
```

Catatan:

- Tidak perlu upload gambar ke server.
- Tidak perlu crop image.
- Tidak perlu compress image.
- Simpan path saja di SQLite.
- Jika user batal mengambil foto, jangan tampilkan error berlebihan.

---

## 30. UI Implementation Notes

Gunakan referensi desain dari folder:

```text id="uh5bby"
docs/ui-reference/
```

Prinsip UI:

1. Light mode only.
2. Warna utama boleh menggunakan coklat/oranye hangat atau hijau lembut.
3. Background terang.
4. Card putih.
5. Rounded corner.
6. Soft shadow sederhana.
7. Jarak antar elemen cukup.
8. Tidak perlu animasi kompleks.
9. Gunakan Material Design sederhana.

Warna yang disarankan:

```text id="avv8g7"
Primary: #6D4C41
Secondary: #FFA726
Background: #FFFBF7
Text: #263238
Subtext: #757575
```

Catatan:

Jika ingin mempertahankan warna hijau dari project sebelumnya, boleh gunakan:

```text id="skzc58"
Primary: #2E7D32
Secondary: #66BB6A
Background: #F7FAF5
```

Namun untuk CatPedia, warna coklat/oranye hangat lebih identik dengan tema kucing.

---

## 31. Manual Testing Checklist

Gunakan checklist ini setelah implementasi.

| No  | Test Case                                     | Status |
| --- | --------------------------------------------- | ------ |
| 1   | Aplikasi dapat dibuka                         | Belum  |
| 2   | Splash screen tampil                          | Belum  |
| 3   | User belum login diarahkan ke Login           | Belum  |
| 4   | Login dengan username/password benar berhasil | Belum  |
| 5   | Login dengan username/password salah gagal    | Belum  |
| 6   | Home menampilkan list ras kucing dari API     | Belum  |
| 7   | Cat Fact Card tampil                          | Belum  |
| 8   | Search ras kucing berjalan                    | Belum  |
| 9   | Detail ras kucing tampil                      | Belum  |
| 10  | Save to My Cats berhasil                      | Belum  |
| 11  | My Cats menampilkan data SQLite               | Belum  |
| 12  | Add Cat berhasil                              | Belum  |
| 13  | Edit Cat berhasil                             | Belum  |
| 14  | Delete Cat berhasil                           | Belum  |
| 15  | Dialog delete muncul                          | Belum  |
| 16  | Kamera dapat mengambil foto                   | Belum  |
| 17  | Foto tampil di form                           | Belum  |
| 18  | Foto tersimpan sebagai path lokal             | Belum  |
| 19  | Profile tampil                                | Belum  |
| 20  | Logout berhasil                               | Belum  |
| 21  | Aplikasi tidak crash saat API gagal           | Belum  |

---

## 32. Hal yang Tidak Perlu Dikerjakan

Agar project tetap sederhana, jangan mengerjakan:

1. Register dengan backend/server (registrasi lokal via SQLite sudah ada).
2. Login backend asli.
3. Firebase.
4. Push notification.
5. AI cat detection.
6. Upload foto ke server.
7. Maps lokasi grooming.
8. Dark mode.
9. Multi-language.
10. Role admin dan user.
11. Clean Architecture.
12. Repository pattern.
13. Unit test.
14. Widget test.
15. Code generation.
16. Complex animation.
17. Advanced dependency injection.
18. Reminder grooming otomatis.

---

## 33. Target Akhir Implementasi

Project dianggap selesai jika:

1. Aplikasi dapat dijalankan.
2. Splash mengecek status login.
3. Login dan logout berjalan.
4. Home menampilkan data ras kucing dari API.
5. Cat fact tampil.
6. Search ras kucing berjalan.
7. Detail ras kucing tampil.
8. Ras kucing dapat disimpan ke My Cats.
9. My Cats menggunakan SQLite.
10. CRUD SQLite berjalan.
11. Form tambah dan edit berjalan.
12. Kamera berjalan.
13. Foto tersimpan sebagai path lokal.
14. UI mengikuti referensi desain.
15. GetX digunakan untuk state dan navigation.
16. Project tetap sederhana dan sesuai `AGENTS.md`.

---

## 34. Kesimpulan

Implementation Guide ini menjadi panduan teknis untuk membangun CatPedia secara bertahap.

Ikuti dokumen ini bersama `AGENTS.md` agar project tetap sederhana, mudah dipahami, dan sesuai dengan materi perkuliahan Flutter.

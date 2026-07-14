import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'package:catpedia_app/dataaccess/my_cat_dataaccess.dart';
import 'package:catpedia_app/model/my_cat.dart';
import 'package:catpedia_app/utils/constants.dart';

class MyCatController extends GetxController {
  var myCats = <MyCat>[].obs;
  var isLoading = false.obs;
  var imagePath = "".obs;

  final MyCatDataAccess myCatDataAccess = MyCatDataAccess();
  final ImagePicker picker = ImagePicker();

  Future<void> loadCats() async {
    try {
      isLoading.value = true;
      List<MyCat> cats = await myCatDataAccess.getAllCats();
      myCats.assignAll(cats);
    } catch (e) {
      Get.snackbar("Gagal", "Terjadi kesalahan database");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addCat(MyCat cat) async {
    try {
      await myCatDataAccess.insertCat(cat);
      await loadCats();
      Get.snackbar("Berhasil", "Data kucing berhasil disimpan");
    } catch (e) {
      debugPrint("Add cat error: $e");
      Get.snackbar("Gagal", "Data kucing gagal disimpan");
    }
  }

  Future<void> updateCat(MyCat cat) async {
    try {
      await myCatDataAccess.updateCat(cat);
      await loadCats();
      Get.back();
      Get.snackbar("Berhasil", "Data kucing berhasil diperbarui");
    } catch (e) {
      debugPrint("Update cat error: $e");
      Get.snackbar("Gagal", "Data kucing gagal diperbarui");
    }
  }

  Future<void> deleteCat(int id) async {
    try {
      await myCatDataAccess.deleteCat(id);
      await loadCats();
      Get.snackbar("Berhasil", "Data kucing berhasil dihapus");
    } catch (e) {
      Get.snackbar("Gagal", "Data kucing gagal dihapus");
    }
  }

  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.camera);

      if (image != null) {
        imagePath.value = image.path;
      }
    } catch (e) {
      debugPrint("Pick image error: $e");
      Get.snackbar("Gagal", "Gagal mengambil foto");
    }
  }

  void clearImage() {
    imagePath.value = "";
  }

  void setImagePath(String path) {
    imagePath.value = path;
  }

  void showDeleteDialog(MyCat cat) {
    Get.dialog(
      AlertDialog(
        title: const Text("Hapus Data Kucing"),
        content: const Text(
          "Apakah kamu yakin ingin menghapus data kucing ini?",
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("Batal")),
          ElevatedButton(
            onPressed: () {
              Get.back();

              if (cat.id != null) {
                deleteCat(cat.id!);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
            ),
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }
}

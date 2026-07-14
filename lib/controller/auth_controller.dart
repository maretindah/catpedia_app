import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:catpedia_app/dataaccess/user_dataaccess.dart';
import 'package:catpedia_app/model/user.dart';
import 'package:catpedia_app/screen/login_screen.dart';
import 'package:catpedia_app/screen/main_screen.dart';
import 'package:catpedia_app/utils/constants.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var isLoggedIn = false.obs;
  var currentUsername = "".obs;
  var currentName = "".obs;

  final UserDataAccess userDataAccess = UserDataAccess();

  Future<void> checkLoginStatus() async {
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      bool status = preferences.getBool("is_logged_in") ?? false;
      isLoggedIn.value = status;
      currentUsername.value = preferences.getString("current_username") ?? "";
      currentName.value = preferences.getString("current_name") ?? "";

      if (status) {
        Get.offAll(() => const MainScreen());
      } else {
        Get.offAll(() => const LoginScreen());
      }
    } catch (e) {
      isLoggedIn.value = false;
      Get.offAll(() => const LoginScreen());
    }
  }

  Future<void> registerUser(
    String name,
    String username,
    String password,
  ) async {
    try {
      isLoading.value = true;
      String cleanUsername = username.trim();

      if (await userDataAccess.isUsernameExists(cleanUsername)) {
        Get.snackbar(
          "Gagal",
          "Username sudah digunakan",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      User user = User(
        name: name.trim(),
        username: cleanUsername,
        password: password,
        createdAt: DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now()),
      );
      await userDataAccess.insertUser(user);

      Get.snackbar(
        "Berhasil",
        "Akun berhasil dibuat",
        backgroundColor: secondaryColor,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.back();
    } catch (e) {
      Get.snackbar(
        "Gagal",
        "Terjadi kesalahan saat membuat akun",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String username, String password) async {
    try {
      isLoading.value = true;
      User? user = await userDataAccess.loginUser(username.trim(), password);

      if (user != null) {
        SharedPreferences preferences = await SharedPreferences.getInstance();
        await preferences.setBool("is_logged_in", true);
        await preferences.setString("current_username", user.username);
        await preferences.setString("current_name", user.name);

        isLoggedIn.value = true;
        currentUsername.value = user.username;
        currentName.value = user.name;
        Get.snackbar(
          "Berhasil",
          "Login berhasil",
          backgroundColor: secondaryColor,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAll(() => const MainScreen());
      } else {
        Get.snackbar(
          "Gagal",
          "Username atau password salah",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Gagal",
        "Terjadi kesalahan saat login",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      await preferences.setBool("is_logged_in", false);
      await preferences.remove("current_username");
      await preferences.remove("current_name");
      isLoggedIn.value = false;
      currentUsername.value = "";
      currentName.value = "";

      Get.offAll(() => const LoginScreen());
      Get.snackbar(
        "Berhasil",
        "Kamu berhasil logout",
        backgroundColor: secondaryColor,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Gagal",
        "Terjadi kesalahan saat logout",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void showLogoutDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text("Logout"),
        content: const Text("Apakah kamu yakin ingin keluar?"),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("Batal")),
          ElevatedButton(
            onPressed: () {
              Get.back();
              logout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
            ),
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}

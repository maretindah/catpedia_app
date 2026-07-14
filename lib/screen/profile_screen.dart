import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:catpedia_app/controller/auth_controller.dart';
import 'package:catpedia_app/controller/my_cat_controller.dart';
import 'package:catpedia_app/utils/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthController authController = Get.find<AuthController>();
  final MyCatController myCatController = Get.find<MyCatController>();

  @override
  void initState() {
    super.initState();
    myCatController.loadCats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildProfileHeader(),
              const SizedBox(height: 28),
              _buildSavedCatsCard(),
              const SizedBox(height: 14),
              _buildInfoCard(
                icon: Icons.info_outline,
                title: "App Version",
                value: appVersion,
              ),
              const SizedBox(height: 28),
              OutlinedButton.icon(
                onPressed: authController.showLogoutDialog,
                icon: const Icon(Icons.logout),
                label: const Text(
                  "Logout",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Obx(() {
      String name = authController.currentName.value.isEmpty
          ? authController.currentUsername.value
          : authController.currentName.value;

      return Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 58,
                backgroundColor: secondaryColor.withValues(alpha: 0.12),
                child: const Icon(Icons.person, color: primaryColor, size: 68),
              ),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: secondaryColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: const Icon(Icons.pets, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(
              color: textColor,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            authController.currentUsername.value,
            style: const TextStyle(color: subTextColor, fontSize: 14),
          ),
          const SizedBox(height: 4),
          const Text(
            "CatPedia User",
            style: TextStyle(color: subTextColor, fontSize: 16),
          ),
        ],
      );
    });
  }

  Widget _buildSavedCatsCard() {
    return Obx(
      () => _buildInfoCard(
        icon: Icons.pets,
        title: "Saved Cats",
        value: myCatController.myCats.length.toString(),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.brown.shade100),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: secondaryColor.withValues(alpha: 0.12),
            child: Icon(icon, color: primaryColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: subTextColor),
        ],
      ),
    );
  }
}

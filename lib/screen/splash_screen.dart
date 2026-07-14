import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:catpedia_app/controller/auth_controller.dart';
import 'package:catpedia_app/utils/constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      authController.checkLoginStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 124,
                height: 124,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: secondaryColor, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withValues(alpha: 0.12),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.pets,
                  color: primaryColor,
                  size: 62,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                appName,
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Discover cat breeds easily",
                style: TextStyle(
                  color: secondaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 70),
              const CircularProgressIndicator(color: secondaryColor),
              const SizedBox(height: 18),
              const Text(
                "Loading...",
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              Container(
                height: 96,
                decoration: BoxDecoration(
                  color: secondaryColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: const Center(
                  child: Icon(
                    Icons.cruelty_free,
                    color: secondaryColor,
                    size: 46,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

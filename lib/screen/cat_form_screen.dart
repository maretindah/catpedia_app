import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:catpedia_app/controller/my_cat_controller.dart';
import 'package:catpedia_app/model/my_cat.dart';
import 'package:catpedia_app/utils/constants.dart';

class CatFormScreen extends StatefulWidget {
  const CatFormScreen({super.key});

  @override
  State<CatFormScreen> createState() => _CatFormScreenState();
}

class _CatFormScreenState extends State<CatFormScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final MyCatController myCatController = Get.find<MyCatController>();

  final TextEditingController catNameController = TextEditingController();
  final TextEditingController breedNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController groomingNoteController = TextEditingController();
  final TextEditingController careNoteController = TextEditingController();

  String mode = "add";
  MyCat? cat;

  bool get isEdit => mode == "edit";

  @override
  void initState() {
    super.initState();

    final dynamic arguments = Get.arguments;
    if (arguments is Map) {
      mode = arguments["mode"]?.toString() ?? "add";
      final dynamic selectedCat = arguments["cat"];
      if (selectedCat is MyCat) {
        cat = selectedCat;
      }
    }

    if (isEdit && cat != null) {
      catNameController.text = cat!.catName;
      breedNameController.text = cat!.breedName;
      ageController.text = cat!.age;
      genderController.text = cat!.gender;
      groomingNoteController.text = cat!.groomingNote;
      careNoteController.text = cat!.careNote;
      myCatController.setImagePath(cat!.localImagePath);
    } else {
      myCatController.clearImage();
    }
  }

  @override
  void dispose() {
    catNameController.dispose();
    breedNameController.dispose();
    ageController.dispose();
    genderController.dispose();
    groomingNoteController.dispose();
    careNoteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit ? "Edit Cat" : "Add Cat",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPhotoArea(),
                const SizedBox(height: 22),
                _buildInputField(
                  label: "Cat Name",
                  hint: "Enter cat name",
                  controller: catNameController,
                  validatorText: "Cat name is required",
                ),
                const SizedBox(height: 14),
                _buildInputField(
                  label: "Breed Name",
                  hint: "Enter breed name",
                  controller: breedNameController,
                  validatorText: "Breed name is required",
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _buildInputField(
                        label: "Age",
                        hint: "Enter age",
                        controller: ageController,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildInputField(
                        label: "Gender",
                        hint: "Enter gender",
                        controller: genderController,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _buildInputField(
                  label: "Grooming Note",
                  hint: "Write grooming note...",
                  controller: groomingNoteController,
                  maxLines: 3,
                  prefixIcon: Icons.notes_outlined,
                ),
                const SizedBox(height: 14),
                _buildInputField(
                  label: "Care Note",
                  hint: "Write care note...",
                  controller: careNoteController,
                  maxLines: 4,
                  prefixIcon: Icons.note_alt_outlined,
                ),
                const SizedBox(height: 22),
                ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(
                    isEdit ? "Update Cat" : "Save Cat",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoArea() {
    return Obx(() {
      String selectedImagePath = myCatController.imagePath.value;

      return InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: myCatController.pickImageFromCamera,
        child: Container(
          width: double.infinity,
          height: isEdit ? 190 : 170,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.brown.shade100),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: _buildPhotoPreview(selectedImagePath),
          ),
        ),
      );
    });
  }

  Widget _buildPhotoPreview(String selectedImagePath) {
    if (selectedImagePath.isNotEmpty) {
      return Stack(
        fit: StackFit.expand,
        children: [
          Image.file(
            File(selectedImagePath),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _buildPhotoEmpty(),
          ),
          _buildCameraBadge(isEdit ? "Change photo" : "Choose photo"),
        ],
      );
    }

    if (isEdit && cat != null && cat!.imageUrl.isNotEmpty) {
      return Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: cat!.imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(color: secondaryColor),
            ),
            errorWidget: (context, url, error) => _buildPhotoEmpty(),
          ),
          _buildCameraBadge("Change photo"),
        ],
      );
    }

    return _buildPhotoEmpty();
  }

  Widget _buildCameraBadge(String text) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.camera_alt, color: primaryColor, size: 18),
            const SizedBox(width: 6),
            Text(
              text,
              style: const TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoEmpty() {
    return Container(
      color: secondaryColor.withValues(alpha: 0.07),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.camera_alt_outlined,
              color: primaryColor,
              size: 34,
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Add cat photo",
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Tap to choose photo",
            style: TextStyle(color: subTextColor, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    String? validatorText,
    int maxLines = 1,
    IconData? prefixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 7),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validatorText == null
              ? null
              : (value) {
                  if (value == null || value.trim().isEmpty) {
                    return validatorText;
                  }
                  return null;
                },
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
          ),
        ),
      ],
    );
  }

  Future<void> _submitForm() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    String createdAt = DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now());

    if (isEdit && cat != null) {
      MyCat updatedCat = MyCat(
        id: cat!.id,
        breedId: cat!.breedId,
        catName: catNameController.text.trim(),
        breedName: breedNameController.text.trim(),
        origin: cat!.origin,
        temperament: cat!.temperament,
        imageUrl: cat!.imageUrl,
        localImagePath: myCatController.imagePath.value,
        age: ageController.text.trim(),
        gender: genderController.text.trim(),
        groomingNote: groomingNoteController.text.trim(),
        careNote: careNoteController.text.trim(),
        createdAt: cat!.createdAt,
      );

      await myCatController.updateCat(updatedCat);
      return;
    }

    MyCat newCat = MyCat(
      breedId: "",
      catName: catNameController.text.trim(),
      breedName: breedNameController.text.trim(),
      origin: "",
      temperament: "",
      imageUrl: "",
      localImagePath: myCatController.imagePath.value,
      age: ageController.text.trim(),
      gender: genderController.text.trim(),
      groomingNote: groomingNoteController.text.trim(),
      careNote: careNoteController.text.trim(),
      createdAt: createdAt,
    );

    await myCatController.addCat(newCat);
    Get.back();
  }
}

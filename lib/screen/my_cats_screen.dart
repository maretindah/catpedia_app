import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:catpedia_app/controller/my_cat_controller.dart';
import 'package:catpedia_app/model/my_cat.dart';
import 'package:catpedia_app/screen/cat_form_screen.dart';
import 'package:catpedia_app/utils/constants.dart';

class MyCatsScreen extends StatefulWidget {
  const MyCatsScreen({super.key});

  @override
  State<MyCatsScreen> createState() => _MyCatsScreenState();
}

class _MyCatsScreenState extends State<MyCatsScreen> {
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
          "My Cats",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: _openAddForm,
            icon: const Icon(Icons.add),
            tooltip: "Add Cat",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddForm,
        backgroundColor: secondaryColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildHeaderCard(),
              const SizedBox(height: 18),
              Expanded(
                child: Obx(() {
                  if (myCatController.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(color: secondaryColor),
                    );
                  }

                  if (myCatController.myCats.isEmpty) {
                    return _buildEmptyState();
                  }

                  return ListView.builder(
                    itemCount: myCatController.myCats.length,
                    itemBuilder: (context, index) {
                      MyCat myCat = myCatController.myCats[index];
                      return _buildMyCatCard(myCat);
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: secondaryColor.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: secondaryColor.withValues(alpha: 0.20)),
      ),
      child: const Row(
        children: [
          Icon(Icons.pets, color: secondaryColor, size: 32),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Your furry companions",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Manage and care for your cats.",
                  style: TextStyle(color: subTextColor, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMyCatCard(MyCat myCat) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: primaryColor.withValues(alpha: 0.10),
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.brown.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: SizedBox(
                width: 108,
                height: 118,
                child: _buildCatImage(myCat),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    myCat.catName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    myCat.breedName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: secondaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildSmallInfo(
                    Icons.calendar_month_outlined,
                    myCat.age.isEmpty ? "Age not set" : myCat.age,
                  ),
                  const SizedBox(height: 5),
                  _buildSmallInfo(
                    Icons.sentiment_satisfied_alt,
                    myCat.gender.isEmpty ? "Gender not set" : myCat.gender,
                  ),
                  const SizedBox(height: 5),
                  _buildSmallInfo(
                    Icons.event_note_outlined,
                    myCat.groomingNote.isEmpty
                        ? "No grooming note"
                        : myCat.groomingNote,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    _openEditForm(myCat);
                  },
                  icon: const Icon(Icons.edit_outlined),
                  color: secondaryColor,
                  tooltip: "Edit",
                ),
                IconButton(
                  onPressed: () {
                    myCatController.showDeleteDialog(myCat);
                  },
                  icon: const Icon(Icons.delete_outline),
                  color: Colors.red,
                  tooltip: "Delete",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCatImage(MyCat myCat) {
    if (myCat.localImagePath.isNotEmpty) {
      return Image.file(
        File(myCat.localImagePath),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildImagePlaceholder(),
      );
    }

    if (myCat.imageUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: myCat.imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: backgroundColor,
          child: const Center(
            child: CircularProgressIndicator(
              color: secondaryColor,
              strokeWidth: 2,
            ),
          ),
        ),
        errorWidget: (context, url, error) => _buildImagePlaceholder(),
      );
    }

    return _buildImagePlaceholder();
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: backgroundColor,
      child: const Center(
        child: Icon(Icons.pets, color: primaryColor, size: 34),
      ),
    );
  }

  Widget _buildSmallInfo(IconData icon, String text, {int maxLines = 1}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: primaryColor, size: 16),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: subTextColor,
              fontSize: 13,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                color: secondaryColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.pets, color: secondaryColor, size: 46),
            ),
            const SizedBox(height: 18),
            const Text(
              "No cats yet",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Your cat list is still empty. Add your first cat to get started.",
              textAlign: TextAlign.center,
              style: TextStyle(color: subTextColor, fontSize: 14),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _openAddForm,
              icon: const Icon(Icons.add),
              label: const Text("Add Cat"),
              style: ElevatedButton.styleFrom(minimumSize: const Size(150, 48)),
            ),
          ],
        ),
      ),
    );
  }

  void _openAddForm() {
    myCatController.clearImage();
    Get.to(() => const CatFormScreen(), arguments: {"mode": "add"})?.then((_) {
      myCatController.loadCats();
    });
  }

  void _openEditForm(MyCat myCat) {
    myCatController.setImagePath(myCat.localImagePath);
    Get.to(
      () => const CatFormScreen(),
      arguments: {"mode": "edit", "cat": myCat},
    )?.then((_) {
      myCatController.loadCats();
    });
  }

}

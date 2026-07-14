import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:catpedia_app/controller/my_cat_controller.dart';
import 'package:catpedia_app/model/cat_breed.dart';
import 'package:catpedia_app/model/my_cat.dart';
import 'package:catpedia_app/utils/constants.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CatBreed catBreed = Get.arguments as CatBreed;
    final MyCatController myCatController = Get.find<MyCatController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Cat Detail",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                height: 280,
                child: _buildLargeImage(catBreed.imageUrl),
              ),
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      catBreed.name,
                      style: const TextStyle(
                        color: textColor,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: primaryColor,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            catBreed.origin,
                            style: const TextStyle(
                              color: subTextColor,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoCard(
                            Icons.calendar_month_outlined,
                            "Life Span",
                            "${catBreed.lifeSpan} years",
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildInfoCard(
                            Icons.monitor_weight_outlined,
                            "Weight",
                            "${catBreed.weight} kg",
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildSection(
                      icon: Icons.pets,
                      title: "Temperament",
                      content: catBreed.temperament,
                    ),
                    const SizedBox(height: 22),
                    _buildSection(
                      icon: Icons.info_outline,
                      title: "Description",
                      content: catBreed.description,
                    ),
                    const SizedBox(height: 28),
                    ElevatedButton.icon(
                      onPressed: () {
                        MyCat myCat = MyCat(
                          breedId: catBreed.breedId,
                          catName: catBreed.name,
                          breedName: catBreed.name,
                          origin: catBreed.origin,
                          temperament: catBreed.temperament,
                          imageUrl: catBreed.imageUrl,
                          localImagePath: "",
                          age: "",
                          gender: "",
                          groomingNote: "",
                          careNote: catBreed.description,
                          createdAt: DateFormat(
                            "yyyy-MM-dd HH:mm:ss",
                          ).format(DateTime.now()),
                        );

                        myCatController.addCat(myCat);
                      },
                      icon: const Icon(Icons.favorite_border),
                      label: const Text(
                        "Save to My Cats",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: secondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLargeImage(String imageUrl) {
    if (imageUrl.isEmpty) {
      return _buildImagePlaceholder();
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        color: backgroundColor,
        child: const Center(
          child: CircularProgressIndicator(color: secondaryColor),
        ),
      ),
      errorWidget: (context, url, error) => _buildImagePlaceholder(),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: backgroundColor,
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.pets, color: primaryColor, size: 58),
            SizedBox(height: 8),
            Text(
              "No image",
              style: TextStyle(color: subTextColor, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: secondaryColor.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: secondaryColor.withValues(alpha: 0.22)),
      ),
      child: Row(
        children: [
          Icon(icon, color: secondaryColor, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: subTextColor, fontSize: 13),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: primaryColor, size: 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color: textColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          content,
          style: const TextStyle(color: textColor, fontSize: 15, height: 1.45),
        ),
      ],
    );
  }
}

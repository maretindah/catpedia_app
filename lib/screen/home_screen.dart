import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:catpedia_app/controller/cat_controller.dart';
import 'package:catpedia_app/model/cat_breed.dart';
import 'package:catpedia_app/screen/detail_screen.dart';
import 'package:catpedia_app/utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CatController catController = Get.find<CatController>();
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (catController.catBreeds.isEmpty) {
      catController.fetchCatBreeds();
    }

    catController.fetchCatFact();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          appName,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchBar(),
              const SizedBox(height: 18),
              _buildCatFactCard(),
              const SizedBox(height: 22),
              const Text(
                "Popular Cat Breeds",
                style: TextStyle(
                  color: textColor,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Obx(() {
                  if (catController.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(color: secondaryColor),
                    );
                  }

                  if (catController.filteredCatBreeds.isEmpty) {
                    if (catController.hasError.value) {
                      return _buildErrorState();
                    }

                    return _buildSearchEmptyState();
                  }

                  return ListView.builder(
                    itemCount: catController.filteredCatBreeds.length,
                    itemBuilder: (context, index) {
                      CatBreed catBreed =
                          catController.filteredCatBreeds[index];
                      return _buildCatBreedCard(catBreed);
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

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Obx(
        () => TextField(
          controller: searchController,
          textInputAction: TextInputAction.search,
          onSubmitted: catController.searchCatBreeds,
          decoration: InputDecoration(
            hintText: "Search cat breeds...",
            prefixIcon: IconButton(
              icon: const Icon(Icons.search),
              color: subTextColor,
              onPressed: () {
                catController.searchCatBreeds(searchController.text);
              },
            ),
            suffixIcon: catController.keyword.value.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close),
                    color: subTextColor,
                    onPressed: () {
                      searchController.clear();
                      catController.clearSearch();
                    },
                  ),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget _buildCatFactCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: secondaryColor.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: secondaryColor.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: secondaryColor,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lightbulb_outline,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Did you know?",
                    style: TextStyle(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    catController.catFact.value,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 13,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Obx(
            () => catController.isFactLoading.value
                ? const SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      color: secondaryColor,
                      strokeWidth: 2.5,
                    ),
                  )
                : IconButton(
                    onPressed: catController.fetchCatFact,
                    icon: const Icon(Icons.refresh),
                    color: secondaryColor,
                    tooltip: "Refresh cat fact",
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCatBreedCard(CatBreed catBreed) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: primaryColor.withValues(alpha: 0.10),
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.brown.shade100),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          catController.selectCatBreed(catBreed);
          Get.to(() => const DetailScreen(), arguments: catBreed);
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: SizedBox(
                  width: 104,
                  height: 104,
                  child: _buildCatImage(catBreed.imageUrl),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      catBreed.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: textColor,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildSmallInfo(
                      Icons.location_on_outlined,
                      catBreed.origin,
                    ),
                    const SizedBox(height: 5),
                    _buildSmallInfo(
                      Icons.sentiment_satisfied_alt,
                      catBreed.temperament,
                      maxLines: 2,
                    ),
                    const SizedBox(height: 5),
                    _buildSmallInfo(
                      Icons.calendar_month_outlined,
                      "${catBreed.lifeSpan} years",
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right, color: primaryColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCatImage(String imageUrl) {
    if (imageUrl.isEmpty) {
      return _buildImagePlaceholder();
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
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

  Widget _buildImagePlaceholder() {
    return Container(
      color: backgroundColor,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.pets, color: primaryColor, size: 30),
          SizedBox(height: 4),
          Text("No image", style: TextStyle(color: subTextColor, fontSize: 11)),
        ],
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

  Widget _buildSearchEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: secondaryColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off,
                color: secondaryColor,
                size: 42,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              "No cat breeds found",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Try searching with another keyword.",
              textAlign: TextAlign.center,
              style: TextStyle(color: subTextColor, fontSize: 14),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () {
                searchController.clear();
                catController.clearSearch();
              },
              icon: const Icon(Icons.close),
              label: const Text("Clear Search"),
              style: ElevatedButton.styleFrom(minimumSize: const Size(160, 48)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.wifi_off_outlined,
                color: Colors.red,
                size: 42,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              "Something went wrong",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Failed to load cat data. Please check your connection and try again.",
              textAlign: TextAlign.center,
              style: TextStyle(color: subTextColor, fontSize: 14),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: catController.fetchCatBreeds,
              icon: const Icon(Icons.refresh),
              label: const Text("Try Again"),
              style: ElevatedButton.styleFrom(minimumSize: const Size(150, 48)),
            ),
          ],
        ),
      ),
    );
  }

}

import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'package:catpedia_app/model/cat_breed.dart';
import 'package:catpedia_app/utils/constants.dart';

class CatController extends GetxController {
  var catBreeds = <CatBreed>[].obs;
  var filteredCatBreeds = <CatBreed>[].obs;
  var selectedCatBreed = Rxn<CatBreed>();
  var isLoading = false.obs;
  var hasError = false.obs;
  var catFact = defaultCatFact.obs;
  var isFactLoading = false.obs;
  var keyword = "".obs;

  Future<void> fetchCatBreeds() async {
    try {
      isLoading.value = true;

      Map<String, String> headers = {};
      if (catApiKey.trim().isNotEmpty &&
          catApiKey !=
              "live_vkocdr7qdfuMcdqqRMxDzFEaofStFcTaDnvcavt50D4ZoWcPRIJkkeBlwJxz5w0w") {
        headers["x-api-key"] = catApiKey;
      }

      http.Response response = await http.get(
        Uri.parse("$catBaseUrl/v1/breeds"),
        headers: headers,
      );

      if (response.statusCode != 200 && headers.isNotEmpty) {
        response = await http.get(Uri.parse("$catBaseUrl/v1/breeds"));
      }

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        List<CatBreed> result = data
            .map((item) => CatBreed.fromMap(item as Map<String, dynamic>))
            .toList();

        hasError.value = false;
        catBreeds.assignAll(result);
        filteredCatBreeds.assignAll(result);
      } else {
        _loadFallbackCatBreeds();
      }
    } catch (e) {
      _loadFallbackCatBreeds();
    } finally {
      isLoading.value = false;
    }
  }

  void searchCatBreeds(String value) {
    keyword.value = value;
    String searchText = value.trim().toLowerCase();

    if (searchText.isEmpty) {
      filteredCatBreeds.assignAll(catBreeds);
      return;
    }

    List<CatBreed> result = catBreeds.where((catBreed) {
      return catBreed.name.toLowerCase().contains(searchText) ||
          catBreed.origin.toLowerCase().contains(searchText) ||
          catBreed.temperament.toLowerCase().contains(searchText);
    }).toList();

    filteredCatBreeds.assignAll(result);
  }

  void clearSearch() {
    keyword.value = "";
    filteredCatBreeds.assignAll(catBreeds);
  }

  void selectCatBreed(CatBreed catBreed) {
    selectedCatBreed.value = catBreed;
  }

  Future<void> fetchCatFact() async {
    try {
      isFactLoading.value = true;

      final response = await http.get(Uri.parse("$catFactBaseUrl/fact"));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        String fact = data["fact"]?.toString() ?? "";
        catFact.value = fact.isEmpty ? defaultCatFact : fact;
      } else {
        catFact.value = defaultCatFact;
      }
    } catch (e) {
      catFact.value = defaultCatFact;
    } finally {
      isFactLoading.value = false;
    }
  }

  void _loadFallbackCatBreeds() {
    List<CatBreed> fallbackData = [
      CatBreed(
        breedId: "pers",
        name: "Persian",
        origin: "Iran",
        temperament: "Calm, gentle, affectionate",
        lifeSpan: "14 - 15",
        weight: "3 - 6",
        description:
            "Persian cats are known for their calm personality, long coat, and gentle nature.",
        referenceImageId: "",
        imageUrl: "",
      ),
      CatBreed(
        breedId: "mcoo",
        name: "Maine Coon",
        origin: "United States",
        temperament: "Friendly, intelligent, playful",
        lifeSpan: "12 - 15",
        weight: "5 - 8",
        description:
            "Maine Coon cats are large, friendly cats with thick fur and playful personalities.",
        referenceImageId: "",
        imageUrl: "",
      ),
      CatBreed(
        breedId: "beng",
        name: "Bengal",
        origin: "United States",
        temperament: "Active, curious, energetic",
        lifeSpan: "12 - 16",
        weight: "3 - 7",
        description:
            "Bengal cats are active and curious cats with a distinctive spotted coat pattern.",
        referenceImageId: "",
        imageUrl: "",
      ),
    ];

    hasError.value = false;
    catBreeds.assignAll(fallbackData);
    filteredCatBreeds.assignAll(fallbackData);
  }
}

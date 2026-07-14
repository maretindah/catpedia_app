import 'package:catpedia_app/utils/constants.dart';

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
    String defaultText = "Data tidak tersedia";
    String referenceImageId = map["reference_image_id"]?.toString() ?? "";
    String weightText = defaultText;

    if (map["weight"] is Map && map["weight"]["metric"] != null) {
      String metric = map["weight"]["metric"].toString();
      if (metric.isNotEmpty) {
        weightText = metric;
      }
    }

    return CatBreed(
      breedId: _readText(map["id"], defaultText),
      name: _readText(map["name"], defaultText),
      origin: _readText(map["origin"], defaultText),
      temperament: _readText(map["temperament"], defaultText),
      lifeSpan: _readText(map["life_span"], defaultText),
      weight: weightText,
      description: _readText(map["description"], defaultText),
      referenceImageId: referenceImageId,
      imageUrl: referenceImageId.isNotEmpty
          ? "$catImageBaseUrl/$referenceImageId.jpg"
          : "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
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

  static String _readText(dynamic value, String defaultText) {
    if (value == null) {
      return defaultText;
    }

    String text = value.toString();
    return text.isEmpty ? defaultText : text;
  }
}

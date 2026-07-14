class MyCat {
  int? id;
  String breedId;
  String catName;
  String breedName;
  String origin;
  String temperament;
  String imageUrl;
  String localImagePath;
  String age;
  String gender;
  String groomingNote;
  String careNote;
  String createdAt;

  MyCat({
    this.id,
    required this.breedId,
    required this.catName,
    required this.breedName,
    required this.origin,
    required this.temperament,
    required this.imageUrl,
    required this.localImagePath,
    required this.age,
    required this.gender,
    required this.groomingNote,
    required this.careNote,
    required this.createdAt,
  });

  factory MyCat.fromMap(Map<String, dynamic> map) {
    return MyCat(
      id: map["id"],
      breedId: map["breed_id"] ?? "",
      catName: map["cat_name"] ?? "",
      breedName: map["breed_name"] ?? "",
      origin: map["origin"] ?? "",
      temperament: map["temperament"] ?? "",
      imageUrl: map["image_url"] ?? "",
      localImagePath: map["local_image_path"] ?? "",
      age: map["age"] ?? "",
      gender: map["gender"] ?? "",
      groomingNote: map["grooming_note"] ?? "",
      careNote: map["care_note"] ?? "",
      createdAt: map["created_at"] ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "breed_id": breedId,
      "cat_name": catName,
      "breed_name": breedName,
      "origin": origin,
      "temperament": temperament,
      "image_url": imageUrl,
      "local_image_path": localImagePath,
      "age": age,
      "gender": gender,
      "grooming_note": groomingNote,
      "care_note": careNote,
      "created_at": createdAt,
    };
  }
}

class BannerModel {
  final String image;


  // Constructor with required fields and optional fields
  BannerModel({
    required this.image,
  });

  // Factory constructor for deserializing from Firestore (Map<String, dynamic>)
  factory BannerModel.fromFirestore(Map<String, dynamic> map) {
    return BannerModel(
      image: map['image'] as String? ?? '', // Required field
    );
  }

  // toFirestore method to serialize the model back to Firestore (JSON)
  Map<String, dynamic> toFirestore() {
    return {
      'image': image,
    };
  }
}
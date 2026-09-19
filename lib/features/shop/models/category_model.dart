class CategoryModel {
  final int categoryId;
  final String name;
  final String image;

  CategoryModel({
    required this.categoryId,
    required this.name,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> map) {
    return CategoryModel(
      categoryId: int.parse(map['categoryId'].toString()), // Ensure proper type conversion
      name: map['name'] as String? ?? '',
      image: map['image'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'name': name,
      'image': image,
    };
  }
}
class Category {
  const Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.description = '',
  });

  final String id;
  final String name;
  final String thumbnail;
  final String description;

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['idCategory'] as String? ?? '',
    name: json['strCategory'] as String? ?? '',
    thumbnail: json['strCategoryThumb'] as String? ?? '',
    description: json['strCategoryDescription'] as String? ?? '',
  );
}

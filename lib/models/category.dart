class Category {
  const Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.description = '',
  });

  final String id;
  final String name;
  final String imageUrl;
  final String description;

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: _stringValue(json['idCategory']),
      name: _stringValue(json['strCategory'], fallback: 'Unknown category'),
      imageUrl: _stringValue(json['strCategoryThumb']),
      description: _stringValue(json['strCategoryDescription']),
    );
  }

  static String _stringValue(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }
}

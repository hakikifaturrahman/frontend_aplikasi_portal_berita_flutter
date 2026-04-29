// News Model
class News {
  final int id;
  final String title;
  final String content;
  final String? excerpt;
  final String? featuredImage;
  final int? categoryId;
  final int views;
  final DateTime createdAt;

  News({
    required this.id,
    required this.title,
    required this.content,
    this.excerpt,
    this.featuredImage,
    this.categoryId,
    required this.views,
    required this.createdAt,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      excerpt: json['excerpt'],
      featuredImage: json['featured_image'],
      categoryId: json['category_id'],
      views: json['views'] ?? 0,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'excerpt': excerpt,
      'featured_image': featuredImage,
      'category_id': categoryId,
      'views': views,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

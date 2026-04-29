// Comment Model
class Comment {
  final int id;
  final int newsId;
  final int userId;
  final String content;
  final String userName;
  final String? userAvatar;
  final DateTime createdAt;

  Comment({
    required this.id,
    required this.newsId,
    required this.userId,
    required this.content,
    required this.userName,
    this.userAvatar,
    required this.createdAt,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      newsId: json['news_id'],
      userId: json['user_id'],
      content: json['content'],
      userName: json['user']['name'] ?? 'Unknown',
      userAvatar: json['user']['avatar'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'news_id': newsId,
      'user_id': userId,
      'content': content,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

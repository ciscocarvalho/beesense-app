class ArticleModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime publishedAt;
  final String? subtitle;
  final String? content;
  final bool isFavorite;

  const ArticleModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.publishedAt,
    this.subtitle,
    this.content,
    this.isFavorite = false,
  });

  ArticleModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    DateTime? publishedAt,
    String? subtitle,
    String? content,
    bool? isFavorite,
  }) {
    return ArticleModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      publishedAt: publishedAt ?? this.publishedAt,
      subtitle: subtitle ?? this.subtitle,
      content: content ?? this.content,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ArticleModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          description == other.description &&
          imageUrl == other.imageUrl &&
          publishedAt == other.publishedAt &&
          subtitle == other.subtitle &&
          content == other.content &&
          isFavorite == other.isFavorite;

  @override
  int get hashCode => id.hashCode ^ title.hashCode ^ description.hashCode ^ imageUrl.hashCode ^ publishedAt.hashCode ^ subtitle.hashCode ^ content.hashCode ^ isFavorite.hashCode;
}

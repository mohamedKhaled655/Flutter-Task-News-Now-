
class Article {
  final String title;
  final String source;
  final String publishedAt;
  final String? imageUrl;
  final String url;

  Article({
    required this.title,
    required this.source,
    required this.publishedAt,
    this.imageUrl,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      source: json['source']['name'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      imageUrl: json['urlToImage'],
      url: json['url'] ?? '',
    );
  }
}

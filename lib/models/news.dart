class News {
  final String status;
  final int totalResults;
  final List<Article> articles;

  News({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  News copyWith({String? status, int? totalResults, List<Article>? articles}) =>
      News(
        status: status ?? this.status,
        totalResults: totalResults ?? this.totalResults,
        articles: articles ?? this.articles,
      );
}

class Article {
  final Source source;
  final String? author;
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final DateTime publishedAt;
  final String content;

  Article({
    required this.source,
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });

  Article copyWith({
    Source? source,
    String? author,
    String? title,
    String? description,
    String? url,
    String? urlToImage,
    DateTime? publishedAt,
    String? content,
  }) => Article(
    source: source ?? this.source,
    author: author ?? this.author,
    title: title ?? this.title,
    description: description ?? this.description,
    url: url ?? this.url,
    urlToImage: urlToImage ?? this.urlToImage,
    publishedAt: publishedAt ?? this.publishedAt,
    content: content ?? this.content,
  );

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'source': source.toJson(),
      'author': author,
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt.toIso8601String(),
      'content': content,
    };
  }

  factory Article.fromJson(Map<String, dynamic> map) {
    return Article(
      source: Source.fromJson(map['source'] as Map<String, dynamic>),
      author: map['author'] as String?,
      title: map['title'] ?? 'No Title',
      description: map['description'] ?? '',
      url: map['url'] ?? '',
      urlToImage: map['urlToImage'] ?? '',
      publishedAt: DateTime.parse(map['publishedAt']),
      content: map['content'] ?? '',
    );
  }
}

class Source {
  final String? id;
  final String name;

  Source({required this.id, required this.name});

  Source copyWith({String? id, String? name}) =>
      Source(id: id ?? this.id, name: name ?? this.name);

  factory Source.fromJson(Map<String, dynamic> map) =>
      Source(id: map['id'] as String?, name: map['name'] ?? 'Unknown Source');
  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

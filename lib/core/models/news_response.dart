import 'article_model.dart';

class NewsResponse {
  final String status;
  final int totalResults;
  final List<Article>? articles;

  const NewsResponse({
    required this.status,
    required this.totalResults,
    this.articles,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'totalResults': totalResults,
      'articles': articles?.map((x) => x.toJson()).toList(),
    };
  }

  factory NewsResponse.fromJson(Map<String, dynamic> map) {
    return NewsResponse(
      status: map['status'] as String,
      totalResults: map['totalResults'] as int,
      articles: map['articles'] != null
          ? List<Article>.from(
              (map['articles'] as List).map(
                (x) => Article.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }
}

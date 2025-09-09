// ignore_for_file: public_member_api_docs, sort_constructors_first

class TopHeadlinesBody {
  final String Country;
  final String? Category;
  final String? sources;
  final String? q;
  final int? pageSize;
  final int? page;

  const TopHeadlinesBody({
    this.Country = 'us',
    this.Category,
    this.sources,
    this.q,
    this.pageSize,
    this.page,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'Country': Country,
      'Category': Category,
      'sources': sources,
      'q': q,
      'pageSize': pageSize,
      'page': page,
    };
  }

  factory TopHeadlinesBody.fromMap(Map<String, dynamic> map) {
    return TopHeadlinesBody(
      Country: map['Country'] as String,
      Category: map['Category'] != null ? map['Category'] as String : null,
      sources: map['sources'] != null ? map['sources'] as String : null,
      q: map['q'] != null ? map['q'] as String : null,
      pageSize: map['pageSize'] != null ? map['pageSize'] as int : null,
      page: map['page'] != null ? map['page'] as int : null,
    );
  }
}

import 'package:flutter/material.dart';

import 'package:new_app/core/views/widgets/article_widget_item.dart';

import '../../../../core/models/article_model.dart';

class RecommendationItemsWidget extends StatelessWidget {
  final List<Article> articles;
  const RecommendationItemsWidget({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),

      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemCount: articles.length,

      itemBuilder: (context, index) {
        final article = articles[index];

        return Padding(
          padding: const EdgeInsets.only(left: 8, top: 12),
          child: ArticleWidgetItem(article: article),
        );
      },
    );
  }
}

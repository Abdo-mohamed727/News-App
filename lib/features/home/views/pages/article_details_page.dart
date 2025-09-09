import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:new_app/core/utils/theme/App_Colors.dart';
import 'package:new_app/core/views/widgets/AppBarButton.dart';

import '../../../../core/models/article_model.dart';
import '../../../../core/models/news_response.dart';

class ArticleDetailsPage extends StatelessWidget {
  final Article article;
  const ArticleDetailsPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final parcedate = DateTime.parse(
      article.publishedAt ?? DateTime.now().toString(),
    );
    final publichedDate = DateFormat.yMMMd().format(parcedate);
    return Scaffold(
      body: Stack(
        children: [
          CachedNetworkImage(
            imageUrl:
                article.urlToImage ??
                'https://archive.org/download/placeholder-image//placeholder-image.jpg',
            width: double.infinity,
            height: size.height * .6,
            fit: BoxFit.cover,
          ),
          Container(
            height: size.height * .6,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                end: Alignment.center,
                begin: Alignment.bottomCenter,
                colors: [
                  AppColors.black.withOpacity(.8),
                  AppColors.black.withOpacity(.4),
                ],
              ),
            ),
          ),
          Positioned(
            top: size.height * .05,
            right: 8,
            left: 8,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppBarbutton(
                    ontap: () {
                      Navigator.of(context).pop();
                    },
                    icon: Icons.arrow_back,
                    size: 35,
                  ),
                  Row(
                    children: [
                      AppBarbutton(
                        ontap: () {},
                        icon: Icons.favorite_outline,
                        size: 35,
                      ),
                      AppBarbutton(ontap: () {}, icon: Icons.share, size: 35),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: size.height * .4),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.primary,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'General',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(color: AppColors.white),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        article.title ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Trending . $publichedDate',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                      color: AppColors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundImage: CachedNetworkImageProvider(
                                    article.urlToImage ?? '',
                                  ),
                                  radius: 25,
                                ),
                                SizedBox(width: 16),
                                Text(
                                  article.author ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            (article.description ?? '') +
                                (article.description ?? ''),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

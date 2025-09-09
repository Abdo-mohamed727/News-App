import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:new_app/core/cubit/cubit/favourite_action_cubit.dart';

import '../../models/article_model.dart';
import '../../utils/Route/App_Routers.dart';
import '../../utils/theme/App_Colors.dart';

class ArticleWidgetItem extends StatelessWidget {
  final Article article;
  final bool issearch;
  final bool isFavourite;
  const ArticleWidgetItem({
    super.key,
    required this.article,
    this.issearch = false,
    this.isFavourite = false,
  });

  @override
  Widget build(BuildContext context) {
    final favActionCubit = BlocProvider.of<FavouriteActionCubit>(context);
    final parcedate = DateTime.parse(
      article.publishedAt ?? DateTime.now().toString(),
    );
    final Dateformated = DateFormat.yMMMd().format(parcedate);

    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(AppRouts.articledetailpage, arguments: article);
      },
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl:
                      article.urlToImage ??
                      'https://archive.org/download/placeholder-image//placeholder-image.jpg',
                  width: issearch ? 150 : 200,
                  height: issearch ? 130 : 180,
                  fit: BoxFit.cover,
                ),
                PositionedDirectional(
                  top: 10,
                  end: 8,
                  child:
                      BlocBuilder<FavouriteActionCubit, FavouriteActionState>(
                        bloc: favActionCubit,
                        buildWhen: (previous, current) =>
                            (current is DoingFavorite &&
                                current.title == article.title) ||
                            (current is FavoriteAdded &&
                                current.title == article.title) ||
                            (current is FavoriteRemoved &&
                                current.title == article.title) ||
                            (current is DoingFavorite &&
                                current.title == article.title),
                        builder: (context, state) {
                          if (state is DoingFavorite) {
                            return CircularProgressIndicator.adaptive();
                          } else if (state is FavoriteAdded ||
                              (state is FavoriteRemoved && !isFavourite)) {
                            return InkWell(
                              onTap: () async =>
                                  await favActionCubit.setFavorite(article),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.grey2,
                                ),
                                child: Icon(
                                  state is FavoriteAdded
                                      ? Icons.favorite_outlined
                                      : Icons.favorite_outline,
                                  size: 30,
                                ),
                              ),
                            );
                          }
                          return InkWell(
                            onTap: () async =>
                                await favActionCubit.setFavorite(article),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.grey2,
                              ),
                              child: Icon(
                                article.isfavourite
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_outlined,
                                size: 30,
                              ),
                            ),
                          );
                        },
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Dateformated,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(color: AppColors.grey),
                ),
                const SizedBox(height: 8),
                Text(
                  article.title ?? '',
                  maxLines: issearch ? 2 : 3,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  article.author ?? '',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w400,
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

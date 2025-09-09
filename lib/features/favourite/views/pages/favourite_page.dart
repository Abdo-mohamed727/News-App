import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:new_app/core/views/widgets/article_widget_item.dart';
import 'package:new_app/features/favourite/favourite_cubit/favourite_cubit.dart';

class FavouritePage extends StatelessWidget {
  const FavouritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favcubit = BlocProvider.of<FavouriteCubit>(context);
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('FAVOURITES'))),
      body: BlocBuilder<FavouriteCubit, FavouriteState>(
        bloc: favcubit,
        buildWhen: (previous, current) =>
            current is FavouriteError ||
            current is FavouriteLooding ||
            current is FavouriteLooded,
        builder: (context, state) {
          if (state is FavouriteLooding) {
            return CircularProgressIndicator.adaptive();
          } else if (state is FavouriteLooded) {
            final articles = state.article;
            if (articles.isEmpty) {
              return Center(child: Text('no articles found'));
            }
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(height: 16),
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  final article = articles[index];
                  return ArticleWidgetItem(article: article, issearch: true);
                },
              ),
            );
          } else if (state is FavouriteError) {
            return Center(child: Text(state.message));
          }
          return SizedBox();
        },
      ),
    );
  }
}

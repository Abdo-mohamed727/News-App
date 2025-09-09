import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app/core/Services/local_database_hive.dart';
import 'package:new_app/core/utils/App_constants.dart';

import 'package:new_app/features/home/models/top_headlines_body.dart';
import 'package:new_app/features/home/views/services/home_services.dart';

import '../../../core/models/article_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeCubitInitial());
  // final localdatabaseservices = LocalDataBaseServices();
  final localdatabasehive = LocalDatabaseHive();

  final homeservices = HomeServices();

  Future<void> getTopHeadLines() async {
    emit(TopHeadlinesLooding());
    try {
      final body = TopHeadlinesBody(Category: 'business', page: 1, pageSize: 7);

      final result = await homeservices.getTopHeadLines(body);
      emit(TopHeadlinesLooded(result.articles));
    } catch (e) {
      emit(TopHeadlinesError(errormessage: e.toString()));
    }
  }

  Future<void> GetRecommendationitems() async {
    emit(RecommendingNewsLooding());
    try {
      final body = TopHeadlinesBody(page: 1, pageSize: 15);
      final result = await homeservices.getTopHeadLines(body);
      final articles = result.articles ?? [];
      final favarticles = await _getFavorites();

      for (int i = 0; i < articles.length; i++) {
        var article = articles[i];
        final isfound = favarticles.any((e) => e.title == article.title);
        if (isfound) {
          article = article.copyWith(isfavourite: true);
          articles[i] = article;
        }
      }
      emit(RecommendingNewsLooded(articles));
    } catch (e) {
      emit(RecommendingNewsError(errormessage: e.toString()));
    }
  }

  Future<List<Article>> _getFavorites() async {
    // final favorites = await localdatabaseservices.GetStringList(
    //   AppConstants.favouritesKey,
    // );
    final favorites = await localdatabasehive.GetData<List<dynamic>?>(
      AppConstants.favouritesKey,
    );
    if (favorites == null) {
      return [];
    }
    // final List<Article> favArticles = [];
    // if (favorites != null) {
    //   for (var favArticleString in favorites) {
    //     final favArticle = Article.fromJson(favArticleString);
    //     favArticles.add(favArticle);
    //   }
    // }
    return favorites.map((e) => e as Article).toList();
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app/core/Services/local_database_hive.dart';

import '../../models/article_model.dart';

import '../../utils/App_constants.dart';

part 'favourite_action_state.dart';

class FavouriteActionCubit extends Cubit<FavouriteActionState> {
  FavouriteActionCubit._internal() : super(FavouriteActionInitial());
  // final localdatabaseservices = LocalDataBaseServices();
  final localdatabasehive = LocalDatabaseHive();
  static final FavouriteActionCubit _instance =
      FavouriteActionCubit._internal();
  factory FavouriteActionCubit() => _instance;

  Future<void> setFavorite(Article article) async {
    emit(DoingFavorite(article.title ?? ''));
    try {
      final favArticles = await _getFavorites();
      final isFound = favArticles.any(
        (element) => element.title == article.title,
      );
      if (isFound) {
        final index = favArticles.indexWhere(
          (element) => element.title == article.title,
        );
        favArticles.remove(favArticles[index]);
        // await localdatabaseservices.SetStringList(
        //   AppConstants.favouritesKey,
        //   favArticles.map((e) => e.toJson()).toList(),
        // );
        await localdatabasehive.SaveData<List<Article>>(
          AppConstants.favouritesKey,
          favArticles,
        );
        emit(FavoriteRemoved(article.title ?? ''));
      } else {
        favArticles.add(article);
        // await localdatabaseservices.SetStringList(
        //   AppConstants.favouritesKey,
        //   favArticles.map((e) => e.toJson()).toList(),
        // );
        await localdatabasehive.SaveData<List<Article>>(
          AppConstants.favouritesKey,
          favArticles,
        );
        emit(FavoriteAdded(article.title ?? ''));
      }
      // debugPrint('favArticles: ${favArticles.length}');
    } catch (e) {
      emit(DoingFavoriteError(e.toString(), article.title ?? ''));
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

import 'package:new_app/core/Services/local_database_hive.dart';
import 'package:new_app/core/utils/App_constants.dart';

import '../../../core/models/article_model.dart';

class FavouriteServices {
  // final localdatabaseservices = LocalDataBaseServices();
  final localdatabasehive = LocalDatabaseHive();
  Future<List<Article>> GetFavourites() async {
    final favArticles = await localdatabasehive.GetData(
      AppConstants.favouritesKey,
    );
    if (favArticles == null) return [];
    return favArticles.map((e) => Article.fromJson(e)).toList();
  }

  Future<List<Article>> GetfavouritesHive() async {
    final favorites = await localdatabasehive.GetData<List<dynamic>?>(
      AppConstants.favouritesKey,
    );
    if (favorites == null) {
      return [];
    }
    return favorites.map((e) => e as Article).toList();
  }
}

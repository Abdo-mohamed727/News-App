import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app/core/cubit/cubit/favourite_action_cubit.dart';
import 'package:new_app/features/favourite/services/favourite_Services.dart';

import '../../../core/models/article_model.dart';

part 'favourite_state.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  FavouriteCubit() : super(FavouriteInitial()) {
    favouriteActionCubit.stream.listen((state) {
      if (state is FavoriteRemoved) {
        GetfavouritesItem();
      }
    });
  }
  final favouriteActionCubit = FavouriteActionCubit();
  final favouriteServices = FavouriteServices();

  Future<void> GetfavouritesItem() async {
    emit(FavouriteLooding());
    try {
      final favarticles = await favouriteServices.GetfavouritesHive();
      for (int index = 0; index < favarticles.length; index++) {
        var article = favarticles[index];
        article = article.copyWith(isfavourite: true);
        favarticles[index] = article;
      }
      emit(FavouriteLooded(favarticles));
    } catch (e) {
      FavouriteError(e.toString());
    }
  }
}

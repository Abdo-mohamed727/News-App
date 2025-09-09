part of 'favourite_action_cubit.dart';

sealed class FavouriteActionState {}

final class FavouriteActionInitial extends FavouriteActionState {}

final class DoingFavorite extends FavouriteActionState {
  final String title;

  DoingFavorite(this.title);
}

final class FavoriteAdded extends FavouriteActionState {
  final String title;

  FavoriteAdded(this.title);
}

final class FavoriteRemoved extends FavouriteActionState {
  final String title;

  FavoriteRemoved(this.title);
}

final class DoingFavoriteError extends FavouriteActionState {
  final String message;
  final String title;

  DoingFavoriteError(this.message, this.title);
}

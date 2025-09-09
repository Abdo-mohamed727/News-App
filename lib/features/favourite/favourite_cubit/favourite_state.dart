part of 'favourite_cubit.dart';

sealed class FavouriteState {}

final class FavouriteInitial extends FavouriteState {}

final class FavouriteLooding extends FavouriteState {}

final class FavouriteLooded extends FavouriteState {
  final List<Article> article;
  FavouriteLooded(this.article);
}

final class FavouriteError extends FavouriteState {
  final String message;
  FavouriteError(this.message);
}

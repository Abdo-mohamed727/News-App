part of 'home_cubit.dart';

sealed class HomeState {}

final class HomeCubitInitial extends HomeState {}

final class TopHeadlinesLooding extends HomeState {}

final class TopHeadlinesLooded extends HomeState {
  final List<Article>? article;

  TopHeadlinesLooded(this.article);
}

final class TopHeadlinesError extends HomeState {
  final String errormessage;

  TopHeadlinesError({required this.errormessage});
}

final class RecommendingNewsLooding extends HomeState {}

final class RecommendingNewsLooded extends HomeState {
  final List<Article>? article;

  RecommendingNewsLooded(this.article);
}

final class RecommendingNewsError extends HomeState {
  final String errormessage;

  RecommendingNewsError({required this.errormessage});
}

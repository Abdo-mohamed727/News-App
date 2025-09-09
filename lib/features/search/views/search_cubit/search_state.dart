part of 'search_cubit.dart';

sealed class SearchState {}

final class SearchInitial extends SearchState {}

final class Searching extends SearchState {}

final class SearchResultLooded extends SearchState {
  final List<Article> articles;
  SearchResultLooded(this.articles);
}

final class SearchResultError extends SearchState {
  final String errormessage;

  SearchResultError(this.errormessage);
}

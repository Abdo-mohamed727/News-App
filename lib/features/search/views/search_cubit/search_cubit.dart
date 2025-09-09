import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app/features/search/models/search_body.dart';
import 'package:new_app/features/search/services/search_services.dart';

import '../../../../core/models/article_model.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());
  final searchservices = Searchservices();

  Future<void> search(String Keyword) async {
    emit(Searching());
    try {
      final body = SearchBody(q: Keyword);
      final responce = await searchservices.Serach(body);
      emit(SearchResultLooded(responce.articles ?? []));
    } catch (e) {
      SearchResultError(e.toString());
    }
  }
}

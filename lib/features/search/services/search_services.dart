import 'package:dio/dio.dart';
import 'package:new_app/core/models/news_response.dart';
import 'package:new_app/core/utils/App_constants.dart';
import 'package:new_app/features/search/models/search_body.dart';

class Searchservices {
  final aDio = Dio();

  Future<NewsResponse> Serach(SearchBody body) async {
    try {
      aDio.options.baseUrl = AppConstants.baseUrl;
      final headers = {'Authorization': 'Bearer ${AppConstants.Apikey}'};
      final response = await aDio.get(
        AppConstants.everyThing,
        queryParameters: body.toMap(),
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return NewsResponse.fromJson(response.data);
      } else {
        throw Exception(response.statusMessage);
      }
    } catch (e) {
      rethrow;
    }
  }
}

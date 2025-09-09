import 'package:dio/dio.dart';
import 'package:new_app/core/models/news_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../../core/utils/App_constants.dart';

part 'search_services_retrofit.g.dart';

@RestApi(baseUrl: AppConstants.baseUrl)
abstract class SearchServicesRetrofit {
  factory SearchServicesRetrofit(Dio dio, {String? baseUrl}) =
      _SearchServicesRetrofit;

  @GET(AppConstants.everyThing)
  Future<NewsResponse> Search(
    @Query('q') String q,
    @Query('page') int page,
    @Query('pageSize') int pageSize,
    @Query('searchIn') String searchIn,
    @Header('Authorization') String apiKey,
  );
}

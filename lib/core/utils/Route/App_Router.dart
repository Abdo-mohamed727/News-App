import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app/core/utils/Route/App_Routers.dart';
import 'package:new_app/features/favourite/favourite_cubit/favourite_cubit.dart';
import 'package:new_app/features/favourite/views/pages/favourite_page.dart';

import 'package:new_app/features/home/views/pages/article_details_page.dart';
import 'package:new_app/features/home/views/pages/home_page.dart';

import 'package:new_app/features/search/views/pages/search_page.dart';
import 'package:new_app/features/search/views/search_cubit/search_cubit.dart';

import '../../models/article_model.dart';

class AppRouter {
  static Route<dynamic> OnGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouts.home:
        return CupertinoPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );
      case AppRouts.articledetailpage:
        final article = settings.arguments as Article;
        return CupertinoPageRoute(
          builder: (_) => ArticleDetailsPage(article: article),
          settings: settings,
        );
      case AppRouts.search:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SearchCubit(),
            child: SearchPage(),
          ),
          settings: settings,
        );
      case AppRouts.favourite:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            create: (context) {
              final favcubit = FavouriteCubit();
              favcubit.GetfavouritesItem();
              return favcubit;
            },
            child: FavouritePage(),
          ),
          settings: settings,
        );
      // case AppRouts.login:
      //   return CupertinoPageRoute(
      //     builder: (_) => LoginPage(),
      //     settings: settings,
      //   );

      default:
        return CupertinoPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text('no routes found'))),
        );
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:new_app/core/Services/local_database_hive.dart';
import 'package:new_app/core/cubit/cubit/favourite_action_cubit.dart';
import 'package:new_app/core/models/article_model.dart';
import 'package:new_app/core/utils/App_constants.dart';
import 'package:new_app/core/utils/Route/App_Router.dart';
import 'package:new_app/core/utils/theme/App_Theme.dart';

import 'core/utils/Route/App_Routers.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  LocalDatabaseHive.Init();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavouriteActionCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppConstants.appName,
        theme: AppTheme.maintheme,
        onGenerateRoute: AppRouter.OnGenerateRoute,
        initialRoute: AppRouts.home,
      ),
    );
  }
}

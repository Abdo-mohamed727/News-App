import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app/core/models/news_response.dart';
import 'package:new_app/core/utils/Route/App_Routers.dart';
import 'package:new_app/core/utils/theme/App_Colors.dart';
import 'package:new_app/core/views/widgets/AppBarButton.dart';
import 'package:new_app/features/home/cubit/home_cubit.dart';

import 'package:new_app/features/home/views/widgets/coustom_carousel_slider.dart';
import 'package:new_app/features/home/views/widgets/recommendation_items_widget.dart';
import 'package:new_app/features/home/views/widgets/top_headlines_titels.dart';

import '../../../../core/views/widgets/app_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldkey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final homecubit = HomeCubit();
        homecubit.getTopHeadLines();
        homecubit.GetRecommendationitems();
        return homecubit;
      },
      child: Scaffold(
        key: _scaffoldkey,
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                _scaffoldkey.currentState!.openDrawer();
              },
              child: DecoratedBox(
                child: Icon(Icons.menu),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.grey2,
                ),
              ),
            ),
          ),
          actions: [
            AppBarbutton(
              ontap: () {
                Navigator.of(context).pushNamed(AppRouts.search);
              },
              icon: Icons.search,
              size: 30,
            ),
            SizedBox(width: 12),
            AppBarbutton(
              ontap: () {},
              icon: Icons.notifications_none_outlined,
              size: 30,
            ),
          ],
        ),
        drawer: const AppDrawer(),
        body: SafeArea(
          child: Builder(
            builder: (context) {
              final homecubit = BlocProvider.of<HomeCubit>(context);
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TopHeadlinesTitels(title: 'Braking News', ontap: () {}),
                      BlocBuilder<HomeCubit, HomeState>(
                        bloc: homecubit,
                        buildWhen: (previous, current) =>
                            current is TopHeadlinesLooded ||
                            current is TopHeadlinesError ||
                            current is TopHeadlinesLooding,
                        builder: (context, state) {
                          if (state is TopHeadlinesLooding) {
                            return CircularProgressIndicator.adaptive();
                          } else if (state is TopHeadlinesLooded) {
                            final article = state.article;
                            return SizedBox(
                              height: 300,
                              child: CoustomCarouselSlider(
                                article: article ?? [],
                              ),
                            );
                          } else if (state is TopHeadlinesError) {
                            return Center(child: Text(state.errormessage));
                          } else {
                            return SizedBox();
                          }
                        },
                      ),
                      TopHeadlinesTitels(title: 'Recommendation', ontap: () {}),
                      BlocBuilder<HomeCubit, HomeState>(
                        bloc: homecubit,
                        buildWhen: (previous, current) =>
                            current is RecommendingNewsError ||
                            current is RecommendingNewsLooded ||
                            current is RecommendingNewsLooding,
                        builder: (context, state) {
                          if (state is RecommendingNewsError) {
                            return CircularProgressIndicator.adaptive();
                          } else if (state is RecommendingNewsLooded) {
                            final article = state.article;
                            return RecommendationItemsWidget(
                              articles: article ?? [],
                            );
                          } else if (state is RecommendingNewsError) {
                            return Center(child: Text(state.errormessage));
                          } else {
                            return SizedBox();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app/core/utils/theme/App_Colors.dart';
import 'package:new_app/core/views/widgets/article_widget_item.dart';
import 'package:new_app/features/search/views/search_cubit/search_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final searchcubit = BlocProvider.of<SearchCubit>(context);
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Search'))),
      body: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8, top: 24),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'search by title',
                prefixIcon: Icon(Icons.search),
                suffixIcon: BlocBuilder<SearchCubit, SearchState>(
                  bloc: searchcubit,
                  buildWhen: (previous, current) =>
                      current is Searching ||
                      current is SearchResultError ||
                      current is SearchResultLooded,
                  builder: (context, state) {
                    if (state is Searching) {
                      return TextButton(onPressed: null, child: Text('search'));
                    }
                    return TextButton(
                      onPressed: () async {
                        await searchcubit.search(_controller.text);
                      },
                      child: Text('search'),
                    );
                  },
                ),
                filled: true,
                fillColor: AppColors.grey2,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                bloc: searchcubit,
                buildWhen: (previous, current) =>
                    current is SearchResultError ||
                    current is Searching ||
                    current is SearchResultLooded,
                builder: (context, state) {
                  if (state is Searching) {
                    return CircularProgressIndicator.adaptive();
                  } else if (state is SearchResultLooded) {
                    final articles = state.articles;
                    if (articles.isEmpty) {
                      return const Center(child: Text('no article founded'));
                    }
                    return ListView.separated(
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemCount: articles.length,
                      itemBuilder: (_, index) {
                        final article = articles[index];
                        return ArticleWidgetItem(
                          article: article,
                          issearch: true,
                        );
                      },
                    );
                  } else if (state is SearchResultError) {
                    return Center(child: Text(state.errormessage));
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:new_app/core/utils/Route/App_Routers.dart';
import 'package:new_app/core/utils/theme/App_Colors.dart';

import '../../../../core/models/article_model.dart';
import '../../../../core/models/news_response.dart';

class CoustomCarouselSlider extends StatefulWidget {
  final List<Article> article;

  const CoustomCarouselSlider({super.key, required this.article});

  @override
  State<CoustomCarouselSlider> createState() => _CoustomCarouselSliderState();
}

class _CoustomCarouselSliderState extends State<CoustomCarouselSlider> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    final List<Widget> imageSliders = widget.article.map((article) {
      final parcedate = DateTime.parse(
        article.publishedAt ?? DateTime.now().toString(),
      );
      final publichedDate = DateFormat.yMMMd().format(parcedate);
      return Container(
        child: InkWell(
          onTap: () {
            Navigator.of(
              context,
            ).pushNamed(AppRouts.articledetailpage, arguments: article);
          },
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(16.0)),
            child: Stack(
              children: <Widget>[
                CachedNetworkImage(
                  imageUrl:
                      article.urlToImage ??
                      'https://archive.org/download/placeholder-image//placeholder-image.jpg',
                  fit: BoxFit.cover,
                  width: 1000.0,
                  height: 300,
                ),
                Positioned(
                  bottom: 0.0,
                  left: 0.0,
                  right: 0.0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(200, 0, 0, 0),
                          Color.fromARGB(0, 0, 0, 0),
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: 10.0,
                      horizontal: 20.0,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              ' ${article.source?.name ?? ''}.$publichedDate ',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          article.title ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: CarouselSlider(
            items: imageSliders,
            carouselController: _controller,
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              aspectRatio: 2.0,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: imageSliders.asMap().entries.map((entry) {
            return GestureDetector(
              onTap: () => _controller.animateToPage(entry.key),
              child: Container(
                width: _current == entry.key ? 25 : 12.0,
                height: 12.0,
                margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                decoration: BoxDecoration(
                  borderRadius: _current == entry.key
                      ? BorderRadius.circular(5)
                      : null,
                  shape: _current == entry.key
                      ? BoxShape.rectangle
                      : BoxShape.circle,
                  color: _current == entry.key
                      ? AppColors.primary.withOpacity(0.9)
                      : AppColors.black.withOpacity(.4),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

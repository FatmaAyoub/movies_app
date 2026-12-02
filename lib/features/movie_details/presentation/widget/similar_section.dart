import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import 'package:movies_app/features/main_navigation/tabs/home_tab/widget/movie_card.dart';

class SimilarSection extends StatelessWidget {
  final List<HomeTabEntities> movies;

  const SimilarSection({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 24.h, bottom: 12.h),
          child: Text(
            StringsManager.similar,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: movies.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            final movie = movies[index];
            return MovieCard(
              image: movie.mediumCoverImage,
              rating: movie.rating,
              onTap: () {
                Navigator.of(context).pushNamed(
                  '/movieDetails',
                  arguments: movie.id,
                );
              },
            );
          },
        ),
      ],
    );
  }
}
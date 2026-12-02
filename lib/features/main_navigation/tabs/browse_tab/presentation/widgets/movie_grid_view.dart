import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/entities/movie_entity.dart';


import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/widgets/movie_grid_item.dart';

class MovieGridView extends StatelessWidget {
  final List<MovieEntity> movies;

  const MovieGridView({super.key,required this.movies});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: movies.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.78,
        ),
        itemBuilder: (context, index) {
          final movie= movies[index];
          return MovieGridItem(
            movieId: movie.id,
              movieUrl: movie.movieUrl,
              rating: movie.rating,
          );
        },
    );
  }
}

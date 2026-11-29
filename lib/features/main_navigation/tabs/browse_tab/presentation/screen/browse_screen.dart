import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/core/resources/colors_manager.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/cubit/browse_cubit.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/cubit/browse_state.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/widgets/genre_tab_bar.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/widgets/movie_grid_view.dart';
import '../../domain/entities/genre_entity.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  final List<GenreEntity> genres = const [
    GenreEntity(name: 'Action'),
    GenreEntity(name: 'Adventure'),
    GenreEntity(name: 'Animation'),
    GenreEntity(name: 'Comedy'),
    GenreEntity(name: 'Crime'),
    GenreEntity(name: 'Drama'),
    GenreEntity(name: 'Horror'),
    GenreEntity(name: 'Romance'),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<BrowseCubit>()..getMoviesByGenre('Action'),
      child: Builder(
        builder: (context) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  GenreTabBar(
                    genres: genres,
                    onGenreSelected: (genre) {
                      context.read<BrowseCubit>().getMoviesByGenre(genre.name);
                    },
                  ),
                  SizedBox(height: 25.h),
                  Expanded(
                    child: Padding(
                      padding: REdgeInsets.symmetric(horizontal: 16.w),
                      child: BlocBuilder<BrowseCubit, BrowseState>(
                        builder: (context, state) {
                          if (state.status == BrowseStatus.loading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (state.status == BrowseStatus.failure) {
                            return Center(
                              child: Text(
                                state.errorMessage ?? 'Something went wrong',
                              ),
                            );
                          }
                          if (state.status == BrowseStatus.success) {
                            if (state.movies.isEmpty) {
                              return Center(
                                child: Text(
                                  'No Movies Found',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        color: ColorsManager.primaryColor,
                                      ),
                                ),
                              );
                            }
                            return MovieGridView(movies: state.movies);
                          }
                          return const Center(child: Text('Select a genre'));
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

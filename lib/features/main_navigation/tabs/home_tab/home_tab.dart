import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/constants/genres_constants.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import 'package:movies_app/features/main_navigation/tabs/home_tab/widget/movie_card.dart';
import '../../presentation/view_model/home_tab_view_model/home_tab_cubit.dart';
import '../../presentation/view_model/home_tab_view_model/home_tab_states.dart';

class HomeTab extends StatefulWidget {
  final ValueChanged<String> onSeeMore;

  const HomeTab({super.key, required this.onSeeMore});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  static int _counter = 0;

  late final String genre;
  late final PageController pageController;
  int currentIndex = 1;

  @override
  void initState() {
    super.initState();
    
    genre = GenresConstants.genres[_counter++ % GenresConstants.genres.length];
    pageController = PageController(viewportFraction: 0.55, initialPage: 1);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeCubit>(param1: genre)..loadMovies(),
      child: BlocBuilder<HomeCubit, HomeTabState>(
        builder: (context, state) {
          switch (state) {
            case Loading():
              {
                return const Center(child: CircularProgressIndicator());
              }
            case Success():
              {
                final movies = state.availableMovies;
                if (movies.isEmpty) {
                  return Center(
                    child: Text(
                      'No movies found',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  );
                }
                return Stack(
                  children: [
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.5,
                        child: CachedNetworkImage(
                          imageUrl: movies[currentIndex].mediumCoverImage,
                          fit: BoxFit.cover,
                          errorWidget: (context, url, error) =>
                          const SizedBox.shrink(),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Theme.of(context).scaffoldBackgroundColor,
                            ],
                            stops: const [0.4, 0.85],
                          ),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.only(bottom: 100.h),
                        child: Column(
                          children: [
                            Image.asset(AssetsManager.avalibleNow,
                                height: 80.h),
                            SizedBox(height: 12.h),
                            SizedBox(
                              height: 300.h,
                              child: PageView.builder(
                                controller: pageController,
                                itemCount: movies.length,
                                onPageChanged: (index) {
                                  setState(() => currentIndex = index);
                                },
                                itemBuilder: (context, index) {
                                  return AnimatedScale(
                                    duration:
                                    const Duration(milliseconds: 250),
                                    scale: index == currentIndex ? 1 : 0.85,
                                    child: MovieCard(
                                      image: movies[index].mediumCoverImage,
                                      rating: movies[index].rating,
                                      onTap: () {
                                        Navigator.of(context).pushNamed(
                                          '/movieDetails',
                                          arguments: movies[index].id,
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Image.asset(
                              AssetsManager.watchNow,
                              height: 100.h,
                              width: 350.w,
                            ),
                            SizedBox(height: 12.h),
                            Padding(
                              padding:
                              EdgeInsets.symmetric(horizontal: 16.w),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    state.genre[0].toUpperCase() +
                                        state.genre.substring(1),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium,
                                  ),
                                  InkWell(
                                    onTap: () =>
                                        widget.onSeeMore(state.genre),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          StringsManager.seeMore,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall!
                                              .copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                          ),
                                        ),
                                        SizedBox(width: 4.w),
                                        Icon(
                                          Icons.arrow_forward,
                                          size: 16.r,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 190.h,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                padding:
                                EdgeInsets.symmetric(horizontal: 16.w),
                                itemCount: state.genreMovies.length,
                                separatorBuilder: (context, index) =>
                                    SizedBox(width: 12.w),
                                itemBuilder: (context, index) {
                                  return SizedBox(
                                    width: 120.w,
                                    child: MovieCard(
                                      image: state
                                          .genreMovies[index].mediumCoverImage,
                                      rating: state.genreMovies[index].rating,
                                      onTap: () {
                                        Navigator.of(context).pushNamed(
                                          '/movieDetails',
                                          arguments:
                                          state.genreMovies[index].id,
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
            case Error():
              {
                return Center(
                  child: Padding(
                    padding: REdgeInsets.all(16.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.message,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        SizedBox(height: 16.h),
                        ElevatedButton(
                          onPressed: () =>
                              context.read<HomeCubit>().loadMovies(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                );
              }
          }
        },
      ),
    );
  }
}
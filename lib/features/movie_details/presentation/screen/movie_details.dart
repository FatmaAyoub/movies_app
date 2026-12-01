import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/resources/assets_manager.dart';
import '../../../../core/resources/colors_manager.dart';
import '../../../../core/resources/strings_manager.dart';
import '../view_model/movie_details_cubit.dart';
import '../view_model/movie_details_states.dart';
import '../widget/cast_section.dart';
import '../widget/genres_section.dart';
import '../widget/screenshots_section.dart';
import '../widget/similar_section.dart';
import '../widget/stat_chip.dart';
class MovieDetails extends StatelessWidget {
  const MovieDetails({super.key});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _onWatch(BuildContext context) async {
    final error = await context.read<MovieDetailsCubit>().addToHistory();
    if (!context.mounted) return;
    _showMessage(context, error ?? 'Added to history');
  }

  Future<void> _onBookmark(BuildContext context) async {
    final error = await context.read<MovieDetailsCubit>().toggleWatchlist();
    if (!context.mounted) return;
    if (error != null) _showMessage(context, error);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MovieDetailsCubit, MovieDetailsState>(
        builder: (context, state) {
          switch (state) {
            case MovieDetailsLoading():
              {
                return const Center(child: CircularProgressIndicator());
              }
            case MovieDetailsSuccess():
              {
                final theme = Theme.of(context);
                final movie = state.movie;
                return SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 420.h,
                        width: double.infinity,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: CachedNetworkImage(
                                imageUrl: movie.posterImage,
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                const Center(
                                    child: CircularProgressIndicator()),
                                errorWidget: (context, url, error) =>
                                    Center(
                                      child: Icon(
                                        Icons.error,
                                        color: theme.colorScheme.error,
                                        size: 30.sp,
                                      ),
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
                                      theme.scaffoldBackgroundColor,
                                    ],
                                    stops: const [0.5, 1],
                                  ),
                                ),
                              ),
                            ),
                            SafeArea(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    IconButton(
                                      onPressed: () =>
                                          Navigator.of(context).pop(),
                                      icon: Icon(
                                        Icons.arrow_back_ios_new,
                                        color: ColorsManager.whiteColor,
                                        size: 22.r,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () => _onBookmark(context),
                                      icon: Icon(
                                        state.isSaved
                                            ? Icons.bookmark_rounded
                                            : Icons.bookmark_border_rounded,
                                        color: state.isSaved
                                            ? ColorsManager.primaryColor
                                            : ColorsManager.whiteColor,
                                        size: 28.r,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Center(
                              child: Image.asset(
                                AssetsManager.watch,
                                width: 80.w,
                                height: 80.h,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                movie.title,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineMedium,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Center(
                              child: Text(
                                movie.year.toString(),
                                style: theme.textTheme.bodyLarge,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              onPressed: () => _onWatch(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorsManager.redColor,
                                foregroundColor: ColorsManager.whiteColor,
                              ),
                              child: Text(StringsManager.watch),
                            ),
                            SizedBox(height: 16.h),
                            Row(
                              spacing: 16.w,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: StatChip(
                                    iconPath: AssetsManager.haret,
                                    value: movie.likeCount.toString(),
                                  ),
                                ),
                                Expanded(
                                  child: StatChip(
                                    iconPath: AssetsManager.clock,
                                    value: movie.runtime.toString(),
                                  ),
                                ),
                                Expanded(
                                  child: StatChip(
                                    iconPath: AssetsManager.star,
                                    value: movie.rating.toStringAsFixed(1),
                                  ),
                                ),
                              ],
                            ),
                            ScreenshotsSection(screenshots: movie.screenshots),
                            SimilarSection(movies: state.similar),
                            if (movie.description.isNotEmpty) ...[
                              Padding(
                                padding: EdgeInsets.only(
                                    top: 24.h, bottom: 12.h),
                                child: Text(
                                  StringsManager.summary,
                                  style: theme.textTheme.titleMedium,
                                ),
                              ),
                              Text(
                                movie.description,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: ColorsManager.whiteColor,
                                ),
                              ),
                            ],
                            CastSection(cast: movie.cast),
                            GenresSection(genres: movie.genres),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
            case MovieDetailsError():
              {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.message,
                          textAlign: TextAlign.center,
                          style: Theme
                              .of(context)
                              .textTheme
                              .titleSmall,
                        ),
                        SizedBox(height: 16.h),
                        ElevatedButton(
                          onPressed: () =>
                              context.read<MovieDetailsCubit>().load(),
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
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import 'package:movies_app/features/main_navigation/tabs/search_tab/presentation/widget/movie_card.dart';

import 'package:movies_app/features/main_navigation/tabs/home_tab/widget/movie_card.dart' hide MovieCard;
import 'package:movies_app/features/main_navigation/tabs/search_tab/presentation/view_model/search_tab_cubit.dart';


class SearchResultsGrid extends StatelessWidget {
  const SearchResultsGrid({
    super.key,
    required this.state,
    required this.controller,
  });

  final SearchTabSuccess state;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: controller,
      slivers: [
        SliverGrid(
          // maxCrossAxisExtent بيخلي عدد الأعمدة يتظبط لوحده حسب عرض الشاشة
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.68,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) => MovieCard(
              movie: state.movies[index],
              onTap: () {
                // TODO: افتح شاشة Movie Details بالـ state.movies[index].id
              },
            ),
            childCount: state.movies.length,
          ),
        ),
        SliverToBoxAdapter(child: _Footer(state: state)),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.state});

  final SearchTabSuccess state;

  @override
  Widget build(BuildContext context) {
    if (state.isLoadingMore) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (state.loadMoreFailed) {
      return Center(
        child: TextButton(
          onPressed: () => context.read<SearchTabCubit>().loadMore(force: true),
          child: Text(StringsManager.retry.tr()),
        ),
      );
    }

    return SizedBox(height: 16.h);
  }
}
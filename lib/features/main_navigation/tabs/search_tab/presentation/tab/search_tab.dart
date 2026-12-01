import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';


import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import 'package:movies_app/features/main_navigation/tabs/search_tab/presentation/view_model/search_tab_cubit.dart';

import 'package:movies_app/features/main_navigation/tabs/search_tab/presentation/widget/search_field.dart';
import 'package:movies_app/features/main_navigation/tabs/search_tab/presentation/widget/search_results_grid.dart';

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SearchTabCubit>(),
      child: const _SearchTabView(),
    );
  }
}

class _SearchTabView extends StatefulWidget {
  const _SearchTabView();

  @override
  State<_SearchTabView> createState() => _SearchTabViewState();
}

class _SearchTabViewState extends State<_SearchTabView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  
  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 300) {
      context.read<SearchTabCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          children: [
            SearchField(onChanged: context.read<SearchTabCubit>().onQueryChanged),
            SizedBox(height: 16.h),
            Expanded(
              child: BlocBuilder<SearchTabCubit, SearchTabState>(
                builder: (context, state) {
                  return switch (state) {
                    SearchTabInitial() || SearchTabEmpty() => const _EmptyView(),
                    SearchTabLoading() =>
                      const Center(child: CircularProgressIndicator()),
                    SearchTabFailure(:final messageKey) =>
                      _FailureView(messageKey: messageKey),
                    SearchTabSuccess success => SearchResultsGrid(
                        state: success,
                        controller: _scrollController,
                      ),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(AssetsManager.empty, height: 0.2.sh),
    );
  }
}

class _FailureView extends StatelessWidget {
  const _FailureView({required this.messageKey});

  final String messageKey;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            messageKey.tr(),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16.sp),
          ),
          SizedBox(height: 8.h),
          TextButton(
            onPressed: () => context.read<SearchTabCubit>().retry(),
            child: Text(StringsManager.retry.tr()),
          ),
        ],
      ),
    );
  }
}
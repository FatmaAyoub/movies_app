import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

class GenresSection extends StatelessWidget {
  final List<String> genres;

  const GenresSection({super.key, required this.genres});

  @override
  Widget build(BuildContext context) {
    if (genres.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 24.h, bottom: 12.h),
          child: Text(
            StringsManager.genres,
            style: theme.textTheme.titleMedium,
          ),
        ),
        Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: [
            for (final g in genres)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: theme.colorScheme.tertiary,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(g, style: theme.textTheme.titleSmall),
              ),
          ],
        ),
      ],
    );
  }
}
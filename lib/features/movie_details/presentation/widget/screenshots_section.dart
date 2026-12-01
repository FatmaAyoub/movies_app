import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

class ScreenshotsSection extends StatelessWidget {
  final List<String> screenshots;

  const ScreenshotsSection({super.key, required this.screenshots});

  @override
  Widget build(BuildContext context) {
    if (screenshots.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 24.h, bottom: 12.h),
          child: Text(
            StringsManager.screenShots,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        for (final image in screenshots)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: CachedNetworkImage(
                imageUrl: image,
                width: double.infinity,
                height: 170.h,
                fit: BoxFit.cover,
                placeholder: (context, url) => SizedBox(
                  height: 170.h,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => SizedBox(
                  height: 170.h,
                  child: Center(
                    child: Icon(
                      Icons.error,
                      color: theme.colorScheme.error,
                      size: 30.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
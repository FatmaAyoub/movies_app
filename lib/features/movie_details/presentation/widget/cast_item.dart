import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/cast_entity.dart';

class CastItem extends StatelessWidget {
  final CastEntity cast;

  const CastItem({super.key, required this.cast});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final placeholder = SizedBox(
      width: 70.w,
      height: 70.h,
      child: Icon(Icons.person, size: 32.r, color: Colors.white54),
    );

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiary,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: cast.imageUrl.isEmpty
                ? placeholder
                : CachedNetworkImage(
              imageUrl: cast.imageUrl,
              width: 70.w,
              height: 70.h,
              fit: BoxFit.cover,
              placeholder: (context, url) => SizedBox(
                width: 70.w,
                height: 70.h,
                child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
              errorWidget: (context, url, error) => placeholder,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name : ${cast.name}',
                  style: theme.textTheme.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6.h),
                Text(
                  'Character : ${cast.characterName}',
                  style: theme.textTheme.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
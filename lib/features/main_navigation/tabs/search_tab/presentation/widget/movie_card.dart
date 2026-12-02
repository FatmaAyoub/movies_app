
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/colors_manager.dart';
import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({super.key, required this.movie, this.onTap});

  final HomeTabEntities movie;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: movie.mediumCoverImage,
              fit: BoxFit.cover,
              placeholder: (_, __) =>
                  const ColoredBox(color: ColorsManager.greyColor),
              errorWidget: (_, __, ___) => const ColoredBox(
                color: ColorsManager.greyColor,
                child: Icon(Icons.broken_image_outlined),
              ),
            ),
            PositionedDirectional(
              top: 8.h,
              start: 8.w,
              child: _RatingChip(rating: movie.rating),
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingChip extends StatelessWidget {
  const _RatingChip({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: ColorsManager.whiteColor,
            ),
          ),
          SizedBox(width: 4.w),
          Icon(Icons.star_rounded, size: 14.r, color: ColorsManager.primaryColor),
        ],
      ),
    );
  }
}
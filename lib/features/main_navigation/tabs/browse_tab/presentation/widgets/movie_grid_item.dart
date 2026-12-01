import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/assets_manager.dart';

class MovieGridItem extends StatelessWidget {
  final String movieUrl;
  final double rating;
  final int movieId;
  const MovieGridItem({super.key,required this.movieUrl , required this.rating , required this.movieId});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(
          '/movieDetails',
          arguments: movieId,
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                movieUrl ,
                fit: .cover,
              ),
            ),
            Positioned(
                top :13.h,
                left: 8.w,
                child: Container(
                  padding: REdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    children: [

                      Text(rating.toString(),style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        fontSize: 16.sp,
                        fontWeight: .w400,
                      ),),
                      SizedBox(width: 5.w),
                      Icon(
                        Icons.star_rounded,
                        size: 14.r,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ),
            ),
          ],),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/colors_manager.dart';

class GenreTabItem extends StatelessWidget {
  final String genre;
  final bool isSelected;
  final VoidCallback onTap;
  const GenreTabItem({
    super.key,
    required this.genre,
    required this.isSelected,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: REdgeInsets.symmetric(horizontal: 20.w , vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
          border: Border.all(color: Theme.of(context).colorScheme.primary,width: 2.w),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Text(genre , style: Theme.of(context).textTheme.titleMedium!.copyWith(color: isSelected ?  ColorsManager.secondaryColor :ColorsManager.primaryColor),),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/colors_manager.dart';

class AvatarGridItem extends StatelessWidget {
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;
  const AvatarGridItem({super.key,required this.onTap, required this.imagePath,required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: REdgeInsetsDirectional.all(8.r),
        decoration: BoxDecoration(
          color: isSelected ? ColorsManager.avatarSelected :Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            width: 2.w,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            imagePath,
            fit: .contain,
          ),
        ),
      ),
    );
  }
}

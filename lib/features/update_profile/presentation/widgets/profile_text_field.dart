
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/resources/assets_manager.dart';

class ProfileTextField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final TextInputAction inputAction;
  final TextInputType keyboardType;
  final String iconPath;
  final String hintText;

  const ProfileTextField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.inputAction,
    required this.keyboardType,
    required this.iconPath,
    required this.hintText
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: .infinity,
      height: 55.72.h,
      child: Container(
        padding: REdgeInsetsDirectional.only(start: 18),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.tertiary,
          borderRadius: BorderRadius.circular(15.r),
          border: BoxBorder.all(
            width: 1,
          ),
        ),
        child: Row(
          spacing: 14.w,
          children: [
            SvgPicture.asset(iconPath),
            Expanded(child: TextFormField(
              keyboardType: keyboardType,
              textInputAction: inputAction,
              controller: controller,
              onChanged: onChanged,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w400,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hintText,
              ),
            ))
          ],
        ),
      ),
    );
  }
}

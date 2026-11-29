import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/colors_manager.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Divider(color: ColorsManager.primaryColor, indent: 24.w, endIndent: 24.w),
    );
    return Row(
      children: [
        line,
        Text(StringsManager.or.tr(),
            style: TextStyle(color: ColorsManager.primaryColor, fontSize: 16.sp)),
        line,
      ],
    );
  }
}
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/colors_manager.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
  
    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: TextStyle(fontSize: 16.sp, color: ColorsManager.whiteColor),
      decoration: InputDecoration(
        hintText: StringsManager.search.tr(),
        prefixIcon: Padding(
          padding: EdgeInsets.all(14.r),
          child: SvgPicture.asset(
            AssetsManager.search,
            width: 24.r,
            height: 24.r,
          ),
        ),
      ),
    );
  }
}
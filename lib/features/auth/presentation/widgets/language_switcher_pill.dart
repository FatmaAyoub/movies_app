

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/colors_manager.dart';

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.locale.languageCode == 'en';

    return GestureDetector(
      onTap: () => context.setLocale(Locale(isEnglish ? 'ar' : 'en')),
      child: Container(
        width: 72.w,
        height: 34.h,
        padding: EdgeInsets.all(3.r),
        decoration: BoxDecoration(
          color: ColorsManager.secondaryColor,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(color: ColorsManager.primaryColor, width: 2),
        ),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 250),
              alignment: isEnglish ? Alignment.centerLeft : Alignment.centerRight,
              child: Container(
                width: 30.r,
                height: 30.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: ColorsManager.primaryColor, width: 2),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AssetsManager.lr, width: 26.r),
                Image.asset(AssetsManager.eg, width: 26.r),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
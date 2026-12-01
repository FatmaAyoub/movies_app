import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/colors_manager.dart';

class ProfileButton extends StatelessWidget {
  final String title;
  final Color buttonColor;
  final TextStyle titleStyle;
  final VoidCallback? onTap;
  final double height;
  final double width;
  final bool isExist;
  final bool isLoading;
  const ProfileButton({super.key,required this.onTap , required this.titleStyle,required this.buttonColor , required this.title ,required this.height , required this.width , required this.isExist , required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        padding: REdgeInsetsDirectional.only(start: 18),
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(15.r),
          border: BoxBorder.all(
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            if(isLoading)
              SizedBox(
                height: 20.h,
                width: 20.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            else ...[
              Text(title,style: titleStyle,),
              SizedBox(width: 10.w,),
              if(isExist)
                Image.asset(AssetsManager.logout,height: 24.h, width: 24.w,fit: .contain,),

            ]

          ],
        ),
      ),
    );
  }
}

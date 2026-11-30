import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/colors_manager.dart';

class EditProfileButton extends StatelessWidget {
  final String title;
  final Color buttonColor;
  final TextStyle titleStyle;
  final VoidCallback? onTap;
  final double height;
  final double width;
  final bool isExist;
  const EditProfileButton({super.key,required this.onTap , required this.titleStyle,required this.buttonColor , required this.title ,required this.height , required this.width , required this.isExist});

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
            Text(title,style: titleStyle,),
            SizedBox(width: 10.w,),
            if(isExist)
              Image.asset(AssetsManager.logout,height: 24.h, width: 24.w,fit: .contain,),

          ],
        ),
      ),
    );
  }
}

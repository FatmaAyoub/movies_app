import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class UpdateProfileButton extends StatelessWidget {
  final bool isLoading;
  final String title;
  final Color buttonColor;
  final TextStyle titleStyle;
  final VoidCallback? onTap;
  const UpdateProfileButton({super.key,required this.title,required this.buttonColor,required this.titleStyle,this.onTap,this.isLoading=false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 55.72.h,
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
            isLoading ? const Center(child: CircularProgressIndicator(color: Colors.black,),): Text(title,style: titleStyle)
          ],
        ),
      ),
    );
  }
}

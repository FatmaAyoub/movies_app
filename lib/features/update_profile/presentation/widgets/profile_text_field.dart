
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/resources/assets_manager.dart';

class ProfileTextField extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<String> onPhoneChanged;

  const ProfileTextField({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.onNameChanged,
    required this.onPhoneChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 19.28.h,
      children: [
        SizedBox(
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
                SvgPicture.asset(AssetsManager.profileUser),
                Expanded(child: TextFormField(
                  controller: nameController,
                  onChanged: onNameChanged,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Name',
                  ),
                ))
              ],
            ),
          ),
        ),
        SizedBox(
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
                SvgPicture.asset(AssetsManager.phone),
                Expanded(child: TextFormField(
                  controller: phoneController,
                  onChanged: onPhoneChanged,
                  keyboardType: TextInputType.phone,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Phone',
                  ),
                ))
              ],
            ),
          ),
        ),
      ],
    );
  }
}

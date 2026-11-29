import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/colors_manager.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    required this.prefixIcon,
    this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  final String hint;
  final String prefixIcon;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscure = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscure,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      style: TextStyle(fontSize: 16.sp, color: ColorsManager.whiteColor),
      decoration: InputDecoration(
        hintText: widget.hint,
        prefixIcon: Padding(
          padding: EdgeInsets.all(14.r),
          child: SvgPicture.asset(widget.prefixIcon, width: 24.r, height: 24.r),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: _obscure
                    ? SvgPicture.asset(AssetsManager.iconEyeoff, width: 24.r)
                    : Icon(Icons.visibility_outlined, size: 24.r),
              )
            : null,
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/colors_manager.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

import '../../../../core/resources/app_constants.dart';
class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(StringsManager.forgotPassword),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(height: 24.h,),
                Image.asset(AssetsManager.forgotpassword,height: 300.h,fit: BoxFit.contain,),
                SizedBox(height: 48.h,),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return StringsManager.passwordCantEmpty;
                    }
                    if (!RegExp(AppConstants.emailRegex).hasMatch(value)) {
                      return StringsManager.invalidEmail;
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: StringsManager.email,
                    prefixIconConstraints: BoxConstraints(
                      minWidth: 25.w + 32.w,
                      minHeight: 31.h,
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsetsDirectional.only(start: 16.w, end: 16.w),
                      child: SvgPicture.asset(
                        AssetsManager.email,
                        width: 25.w,
                        height: 31.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24.h,),
                ElevatedButton(
                    onPressed: (){},
                    child: Text(StringsManager.verifyEmail,style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: ColorsManager.secondaryColor,
                      fontWeight: FontWeight.w400
                    ),),
                )
              ],
            ),
          ),
        )
      ),

    );
  }
}

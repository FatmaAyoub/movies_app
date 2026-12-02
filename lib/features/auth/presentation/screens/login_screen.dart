
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/routes.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import 'package:movies_app/core/reusable_components/custom_button.dart';
import 'package:movies_app/core/utils/ui_helpers.dart';
import 'package:movies_app/core/utils/validators.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:movies_app/features/auth/presentation/widgets/auth_redirect_row.dart';
import 'package:movies_app/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:movies_app/features/auth/presentation/widgets/language_switcher_pill.dart';
import 'package:movies_app/features/auth/presentation/widgets/or_divider.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login(BuildContext context) {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            showAppSnackBar(context, state.messageKey.tr());
          } else if (state is AuthSuccess) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.home,
              (_) => false,
            );
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Image.asset(AssetsManager.logo, height: 120.h),
                    SizedBox(height: 48.h),
                    CustomTextField(
                      controller: _emailController,
                      hint: StringsManager.email.tr(),
                      prefixIcon: AssetsManager.email,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.email,
                    ),
                    SizedBox(height: 24.h),
                    CustomTextField(
                      controller: _passwordController,
                      hint: StringsManager.password.tr(),
                      prefixIcon: AssetsManager.lock,
                      isPassword: true,
                      validator: Validators.required,
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, Routes.forgetPassword),
                        child: Text(
                          StringsManager.forgotPassword.tr(),
                          style: TextStyle(fontSize: 14.sp),
                        ),
                      ),
                    ),


                    SizedBox(height: 16.h),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) => CustomButton(
                        text: StringsManager.login.tr(),
                        isLoading: state is AuthLoading,
                        onPressed: () => _login(context),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    AuthRedirectRow(
                      text: StringsManager.dontHaveAccount.tr(),
                      actionText: StringsManager.createOne.tr(),
                      onTap: () =>
                          Navigator.pushNamed(context, Routes.register),
                    ),
                    SizedBox(height: 8.h),
                    const OrDivider(),



                    // SizedBox(height: 24.h),
                    // ElevatedButton.icon(
                    //   onPressed: () {}, 
                    //   icon: SvgPicture.asset(AssetsManager.google, width: 24.r),
                    //   label: Text(StringsManager.loginWithGoogle.tr()),
                    // ),



                   SizedBox(height: 24.h),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) => ElevatedButton.icon(
                        onPressed: state is AuthLoading
                            ? null
                            : () {
                                FocusScope.of(context).unfocus();
                                context.read<AuthCubit>().signInWithGoogle();
                              },
                        icon: SvgPicture.asset(
                          AssetsManager.google,
                          width: 24.r,
                        ),
                        label: Text(StringsManager.loginWithGoogle.tr()),
                      ),
                    ),



                    SizedBox(height: 24.h),
                    const LanguageSwitch(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
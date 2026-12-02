
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/routes.dart';

import 'package:movies_app/core/reusable_components/custom_button.dart';

import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

import 'package:movies_app/core/utils/ui_helpers.dart';
import 'package:movies_app/core/utils/validators.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:movies_app/features/auth/presentation/widgets/auth_redirect_row.dart';
import 'package:movies_app/features/auth/presentation/widgets/avatar_picker.dart';
import 'package:movies_app/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:movies_app/features/auth/presentation/widgets/language_switcher_pill.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  int _selectedAvatar = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _register() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().register(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          phone: _phoneController.text.trim(),
          avatarIndex: _selectedAvatar,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          showAppSnackBar(context, state.messageKey.tr());
        } else if (state is AuthSuccess) {
          Navigator.pushNamedAndRemoveUntil(context, Routes.home, (_) => false);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(StringsManager.register.tr())),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  AvatarPicker(onChanged: (index) => _selectedAvatar = index),
                  SizedBox(height: 24.h),
                  CustomTextField(
                    controller: _nameController,
                    hint: StringsManager.name.tr(),
                    prefixIcon: AssetsManager.user,
                    validator: Validators.required,
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: _emailController,
                    hint: StringsManager.email.tr(),
                    prefixIcon: AssetsManager.email,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: _passwordController,
                    hint: StringsManager.password.tr(),
                    prefixIcon: AssetsManager.lock,
                    isPassword: true,
                    validator: Validators.password,
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: _confirmPasswordController,
                    hint: StringsManager.confirmPassword.tr(),
                    prefixIcon: AssetsManager.lock,
                    isPassword: true,
                    validator: (value) => Validators.confirmPassword(
                      value,
                      _passwordController.text,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: _phoneController,
                    hint: StringsManager.phoneNumber.tr(),
                    prefixIcon: AssetsManager.phone,
                    keyboardType: TextInputType.phone,
                    validator: Validators.phone,
                  ),
                  SizedBox(height: 32.h),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) => CustomButton(
                      text: StringsManager.createAccount.tr(),
                      isLoading: state is AuthLoading,
                      onPressed: _register,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  AuthRedirectRow(
                    text: StringsManager.alreadyHaveAccount.tr(),
                    actionText: StringsManager.login.tr(),
                    onTap: () => Navigator.pop(context),
                  ),
                  SizedBox(height: 8.h),
                  const LanguageSwitch(),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
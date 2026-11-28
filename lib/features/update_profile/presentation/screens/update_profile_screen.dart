import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/core/resources/colors_manager.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_cubit.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_states.dart';
import 'package:movies_app/features/update_profile/presentation/widgets/profile_avatar.dart';
import 'package:movies_app/features/update_profile/presentation/widgets/profile_text_field.dart';
import 'package:movies_app/features/update_profile/presentation/widgets/update_profile_button.dart';
import 'package:show_toast/show_toast.dart';

import '../../../../core/resources/assets_manager.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final nameController =
  TextEditingController(text: 'Mafaz Mohammed');
  final phoneController =
  TextEditingController(text: '010101010');

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=> getIt<UpdateProfileCubit>(
        param1: nameController.text,
        param2: phoneController.text
      ),
      child: Builder(
        builder: (context) {
          return BlocListener<UpdateProfileCubit , UpdateProfileStates>(
            listener: (context, state) {
              if(state.status == UpdateProfileStatus.success){
                context.showToastMessage(
                  message: 'Profile updated successfully',
                  type: ToastType.success,
                  alignment: .center,
                  backgroundColor: ColorsManager.secondaryColor
                );
                context.read<UpdateProfileCubit>().resetStatus();
              }else if(state.status == UpdateProfileStatus.failure){
                context.showToastMessage(
                  message: state.errorMessage ?? 'Something went wrong',
                  type: ToastType.warning,
                  alignment: .center,
                    backgroundColor: ColorsManager.secondaryColor
                );
                context.read<UpdateProfileCubit>().resetStatus();
              }
            },
            child: SafeArea(
              child: Scaffold(
                resizeToAvoidBottomInset: true,
                appBar: AppBar(
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  title: Text(StringsManager.pickAvatar.tr()),
                  leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
                ),
                body: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(16.w),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Center(child: ProfileAvatar()),
                        SizedBox(height: 37.h,),

                        ProfileTextField(
                          nameController: nameController,
                          phoneController: phoneController,
                          onNameChanged:  context.read<UpdateProfileCubit>().updateName,
                          onPhoneChanged: context.read<UpdateProfileCubit>().updatePhone,
                        ),

                        SizedBox(height: 30.28.h,),
                        Text(StringsManager.resetPassword.tr(),style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: .w400),),
                        SizedBox(height: 200.h),
                        UpdateProfileButton(
                          onTap: () {},
                          title: StringsManager.deleteAccount.tr(),
                          buttonColor: Theme.of(context).colorScheme.error,
                          titleStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                            fontWeight: .w400,
                            fontFamily: 'Inter',
                          ),
                        ),
                        SizedBox(height: 19.h,),
                        BlocBuilder<UpdateProfileCubit ,UpdateProfileStates>(
                          builder: (context, state) {
                            return UpdateProfileButton(
                              title: StringsManager.updateData.tr(),
                              buttonColor: Theme.of(context).colorScheme.primary,
                              titleStyle: Theme.of(context).textTheme.labelMedium!,
                              isLoading: state.status == UpdateProfileStatus.loading,
                              onTap: state.status == UpdateProfileStatus.loading ? null : (){
                                context.read<UpdateProfileCubit>().updateProfile();
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

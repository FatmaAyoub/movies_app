import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/core/resources/routes.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_cubit.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_states.dart';
import 'package:movies_app/features/update_profile/presentation/widgets/delete_account_dialog.dart';
import 'package:movies_app/features/update_profile/presentation/widgets/profile_avatar.dart';
import 'package:movies_app/features/update_profile/presentation/widgets/profile_text_field.dart';
import 'package:movies_app/features/update_profile/presentation/widgets/update_profile_button.dart';
import 'package:show_toast/show_toast.dart';

import '../../../../core/resources/assets_manager.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';

class UpdateProfileScreen extends StatefulWidget {
  final String name;
  final String phone;
  final int avatarId;
  const UpdateProfileScreen({
    super.key,
    required this.name,
    required this.phone,
    required this.avatarId,});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    phoneController = TextEditingController(text: widget.phone);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>getIt<AuthCubit>(),
      child: BlocProvider(
        create: (context)=> getIt<UpdateProfileCubit>(
          param1: ProfileEntity(
            name: widget.name,
            phone: widget.phone,
            avatarId: widget.avatarId
          ),
        ),
        child: Builder(
          builder: (context) {
            return BlocListener<AuthCubit ,AuthState>(
              listener: (context, state) {
                if (state is AuthAccDeleted) {
                  // go back to login screen , and remove all routes in stack
                  Navigator.pushNamedAndRemoveUntil(context, Routes.login,(route) => false,);
                } else if (state is AuthFailure) {
                  context.showToastMessage(
                      message: state.messageKey ,
                      alignment: .center,
                      backgroundColor:  Colors.white,
                      type: ToastType.warning,
                  );
                }
              },
              child: BlocListener<UpdateProfileCubit , UpdateProfileStates>(
                listener: (context, state) {
                  if (state.status == UpdateProfileStatus.success) {
                    Navigator.pop(context, true);
                  }else if(state.status == UpdateProfileStatus.failure){
                    context.showToastMessage(
                      message: state.errorMessage ?? 'Something went wrong',
                      type: ToastType.warning,
                      alignment: .center,
                        backgroundColor:  Colors.white
                    );
                    context.read<UpdateProfileCubit>().resetStatus();
                  }
                },
                child: SafeArea(
                  child: Scaffold(
                    appBar: AppBar(
                      elevation: 0,
                      scrolledUnderElevation: 0,
                      title: Text(StringsManager.pickAvatar.tr()),
                      leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back)),
                    ),
                    body: SingleChildScrollView(
                      child: Padding(
                        padding: REdgeInsets.all(16.w),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Center(child: ProfileAvatar()),
                            SizedBox(height: 37.h,),

                            ProfileTextField(
                              keyboardType: TextInputType.name,
                              inputAction: TextInputAction.next,
                              hintText: StringsManager.name.tr(),
                              iconPath: AssetsManager.profileUser,
                              controller: nameController,
                              onChanged:  context.read<UpdateProfileCubit>().updateName,
                            ),
                            SizedBox(height:  19.28.h,),
                            ProfileTextField(
                              keyboardType:  TextInputType.phone,
                              inputAction: TextInputAction.done,
                              hintText: StringsManager.phoneNumber.tr(),
                              iconPath: AssetsManager.phone,
                              controller: phoneController,
                              onChanged: context.read<UpdateProfileCubit>().updatePhone,
                            ),

                            SizedBox(height: 30.28.h,),

                            InkWell(
                                onTap: (){
                                  Navigator.pushNamed(context, Routes.forgetPassword);
                                },
                                child: Text(StringsManager.resetPassword.tr(),style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: .w400),)),
                            SizedBox(height: 200.h),
                            BlocBuilder<AuthCubit ,AuthState>(
                              builder: ( context,  state) {

                                final isLoading = state is AuthLoading;

                                return UpdateProfileButton(
                                  isLoading: isLoading,
                                  onTap: isLoading ? null : () async{
                                    final confirmed = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => const DeleteAccountDialog(),
                                    );
                                    if (confirmed != true || !context.mounted) return;
                                    context.read<AuthCubit>().deleteAccount();
                                  },
                                  title: StringsManager.deleteAccount.tr(),
                                  buttonColor: Theme.of(context).colorScheme.error,
                                  titleStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                                    fontWeight: .w400,
                                    fontFamily: 'Inter',
                                  ),
                                );
                              },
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
              ),
            );
          },
        ),
      ),
    );
  }
}

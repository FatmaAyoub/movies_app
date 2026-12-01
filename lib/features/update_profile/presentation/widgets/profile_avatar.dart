import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_cubit.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_states.dart';
import 'package:movies_app/features/update_profile/presentation/widgets/avatar_bottom_sheet.dart';

import '../../../../core/resources/avatar_assets_manager.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpdateProfileCubit , UpdateProfileStates>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () => showAvatarPicker(context),
          child:  Container(
            width: 150.w,
            height: 150.h,
            child: CircleAvatar(
              radius: 60.r,
              backgroundImage:AssetImage(AvatarAssetsManager.avatars[state.selectedAvatarId]!),
            ),
          ),
        );
      },
    );

  }

  void showAvatarPicker(BuildContext context){
    final cubit = context.read<UpdateProfileCubit>();
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return BlocProvider.value(
            value: cubit,
            child : const AvatarBottomSheet(),
          );
        }
    );
  }
}



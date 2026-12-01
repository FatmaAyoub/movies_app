import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_cubit.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_states.dart';

import '../../../../core/resources/avatar_assets_manager.dart';
import 'avatar_grid_item.dart';

class AvatarGrid extends StatelessWidget {
  const AvatarGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder <UpdateProfileCubit , UpdateProfileStates>(
        builder: (context, state) {
          return  GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: AvatarAssetsManager.avatars.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 18,
              mainAxisSpacing: 19,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final avatarId = index +1 ;
              final avatar = AvatarAssetsManager.avatars[avatarId]!;
              return AvatarGridItem(
                imagePath: avatar,
                isSelected: state.selectedAvatarId == avatarId ,
                onTap: (){
                  context.read<UpdateProfileCubit>().selectAvatar(avatarId);
                  Navigator.pop(context);
                },
              );
            },
          );
        },
    );
  }
}

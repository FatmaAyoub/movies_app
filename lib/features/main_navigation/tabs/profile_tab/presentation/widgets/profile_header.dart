import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String avatarPath;
  final int wishListCounter;
  final int historyCounter;
  const ProfileHeader({
    super.key,
    required this.name,
    required this.avatarPath,
    required this.wishListCounter,
    required this.historyCounter,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 46.w,
      children: [
        CircleAvatar(
          radius: 65.r,
          backgroundImage: AssetImage('assets/images/user_5.png'),
        ),

        Column(
          children: [
            Text('10',style: Theme.of(context).textTheme.titleMedium,),
            Text('WATCH LIST',style: Theme.of(context).textTheme.titleMedium,),
          ],
        ),

        Column(
          children: [
            Text('20',style: Theme.of(context).textTheme.titleMedium,),
            Text('History',style: Theme.of(context).textTheme.titleMedium,),
          ],
        )
      ],
    );
  }
}

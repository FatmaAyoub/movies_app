import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import '../../../../../../../core/resources/assets_manager.dart';
import '../widgets/edit_profile_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: SafeArea(
           child: Padding(
             padding: const EdgeInsets.all(16),
             child: Column(
               crossAxisAlignment: .start,
               children: [
                 Row(
                   spacing: 40.w,
                   children: [
                     CircleAvatar(
                       radius: 50.r,
                       backgroundImage: AssetImage('assets/images/user_5.png'),
                     ),

                     Row(
                       spacing: 38.w,
                       children: [
                         Column(
                           children: [
                             Text('10',style: Theme.of(context).textTheme.titleMedium,),
                             SizedBox(height: 10.h,),
                             Text('WATCH LIST',style: Theme.of(context).textTheme.titleMedium,),
                           ],
                         ),
                         Column(
                           children: [
                             Text('20',style: Theme.of(context).textTheme.titleMedium,),
                             SizedBox(height: 10.h,),
                             Text('History',style: Theme.of(context).textTheme.titleMedium,),
                           ],
                         )
                       ],
                     ),
                   ],
                 ),
                 SizedBox(height: 30.h,),
                 Text('Yara Mohammed',style: Theme.of(context).textTheme.titleMedium,),
                 SizedBox(height: 20.h,),
                 Row(
                   spacing: 10.w,
                   children: [
                     EditProfileButton(
                       isExist: false,
                       height: 56.h,
                       width: 220.w,
                       onTap: (){},
                       title: StringsManager.editProfile,
                       buttonColor: Theme.of(context).colorScheme.primary,
                       titleStyle: Theme.of(context).textTheme.labelMedium!,
                     ),
                     EditProfileButton(
                       isExist: true,
                       width: 135.w,
                       height: 56.h,
                       onTap: (){},
                       title: StringsManager.exit,
                       buttonColor: Theme.of(context).colorScheme.error,
                       titleStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                         fontWeight: .w400,
                         fontFamily: 'Inter',
                       ),
                     ),
               ],
             ),
                 SizedBox(height: 30.h,),
                 Row(
                   crossAxisAlignment: .center,
                   mainAxisAlignment: .spaceEvenly,
                   children: [
                     Expanded(
                       child: GestureDetector(
                         onTap: (){
                           setState(() {
                             selectedTab = 0;
                           });
                         },
                         child: Column(
                           children: [
                             Image.asset(AssetsManager.list,height: 50.h, width: 50.w),
                             Text(StringsManager.wishList,style: Theme.of(context).textTheme.titleMedium!.copyWith(
                               fontWeight: .w400,
                               fontFamily: 'Inter',
                             ),),
                             SizedBox(height: 10.h),
                             AnimatedContainer(
                               duration: const Duration(milliseconds: 200),
                               height: 3.h,
                               width: double.infinity,
                               color: selectedTab == 0
                                   ? Theme.of(context).colorScheme.primary
                                   : Colors.transparent,
                             ),
                           ],
                         ),
                       ),
                     ),


                     Expanded(
                       child: GestureDetector(
                         onTap: (){
                           setState(() {
                             selectedTab = 1;
                           });
                         },
                         child: Column(
                           children: [
                             SvgPicture.asset(AssetsManager.folder,height: 50.h, width: 50.w),
                             Text(StringsManager.history,style: Theme.of(context).textTheme.titleMedium!.copyWith(
                               fontWeight: .w400,
                               fontFamily: 'Inter',
                             ),
                             ),
                             SizedBox(height: 10.h),
                             AnimatedContainer(
                               duration: const Duration(milliseconds: 200),
                               height: 3.h,
                               width: double.infinity,
                               color: selectedTab == 1
                                   ? Theme.of(context).colorScheme.primary
                                   : Colors.transparent,
                             ),
                           ],
                         ),
                       ),
                     ),
                   ],
                 )
             ]
           )
       ),
       )
    );
  }
}

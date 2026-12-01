import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/profile_cubit.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/profile_states.dart';
import 'package:movies_app/core/resources/avatar_assets_manager.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/watch_list_states.dart';
import 'package:movies_app/features/update_profile/presentation/screens/update_profile_screen.dart';
import 'package:show_toast/show_toast.dart';
import '../../../../../../../core/resources/assets_manager.dart';
import '../../../../../../core/resources/routes.dart';
import '../../../../../auth/data/auth_remote_data_source.dart';
import '../../../browse_tab/presentation/widgets/movie_grid_view.dart';
import '../cubit/watch_list_cubit.dart';
import '../widgets/profile_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (_) => getIt<AuthCubit>(),
        ),
        BlocProvider<ProfileCubit>(
          create: (_) => getIt<ProfileCubit>()..getProfileData(),
        ),
        BlocProvider<WatchListCubit>(
          create: (_) => getIt<WatchListCubit>()..getWatchlistMovies(),
        ),
      ],
       child : Scaffold(
          body: BlocBuilder<ProfileCubit , ProfileStates>(
              builder: (context, state) {
                if(state.status == ProfileStatus.loading || state.status == ProfileStatus.initial){
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if(state.status == ProfileStatus.failure){
                  return Center(
                    child: Text(state.errorMessage ?? 'Something went wrong'),
                  );
                }
                final user = state.user!;

                return  BlocListener<AuthCubit , AuthState>(
                  listener: (context, state) {
                    if(state is AuthLoggedOut){
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        Routes.login,
                            (route) => false,
                      );
                    }else if(state is AuthFailure){
                      context.showToastMessage(
                        message: state.messageKey,
                        type: ToastType.warning,
                        alignment: .center,
                        backgroundColor: Colors.white,
                      );
                    }
                  },
                  child: Column(
                    children: [
                      Container(
                        width: .infinity,
                        color: Theme.of(context).colorScheme.tertiary,
                        child: Padding(
                            padding:  REdgeInsets.all(16.sp),
                            child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  SizedBox(height: 52.h,),
                                  Row(
                                    spacing: 40.w,
                                    children: [
                                      CircleAvatar(
                                        radius: 50.r,
                                        backgroundImage: AssetImage(AvatarAssetsManager.avatars[user.avatarIndex]?? AvatarAssetsManager.avatars[1]!),
                                      ),

                                      BlocBuilder<WatchListCubit , WatchListStates>(
                                        builder: (context, state) {
                                          return  Row(
                                            spacing: 38.w,
                                            children: [
                                              Column(
                                                children: [
                                                  Text(state.watchlistCount.toString(),style: Theme.of(context).textTheme.titleMedium,),
                                                  SizedBox(height: 10.h,),
                                                  Text('WATCH LIST',style: Theme.of(context).textTheme.titleMedium,),
                                                ],
                                              ),
                                              Column(
                                                children: [
                                                  Text(state.historyCount.toString(),style: Theme.of(context).textTheme.titleMedium,),
                                                  SizedBox(height: 10.h,),
                                                  Text('History',style: Theme.of(context).textTheme.titleMedium,),
                                                ],
                                              )
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 30.h,),
                                  Text(user.name,style: Theme.of(context).textTheme.titleMedium,),
                                  SizedBox(height: 20.h,),
                                  Row(
                                    spacing: 10.w,
                                    children: [
                                      ProfileButton(
                                        isLoading: false,
                                        isExist: false,
                                        height: 56.h,
                                        width: 220.w,
                                        onTap: ()async{
                                          final updated = await Navigator.push<bool>(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) => UpdateProfileScreen(
                                                      name: user.name,
                                                      phone: user.phone,
                                                      avatarId: user.avatarIndex
                                                  ),
                                              ),
                                          );
                                          // first check if mounted(lesa el widget connected)
                                          if(updated == true && context.mounted){
                                            await context.read<ProfileCubit>().getProfileData();
                                            // after fireBase request finish check mounted again .
                                            if(!context.mounted)return;
                                            // mounting succesefuly not removed => show toast message
                                            context.showToastMessage(
                                              message: 'Profile updated successfully',
                                              type: ToastType.success,
                                              alignment: .center,
                                              backgroundColor: Colors.white,
                                            );
                                          }
                                        },
                                        title: StringsManager.editProfile,
                                        buttonColor: Theme.of(context).colorScheme.primary,
                                        titleStyle: Theme.of(context).textTheme.labelMedium!,
                                      ),
                                      BlocBuilder<AuthCubit , AuthState>(
                                        builder: (context, state) {
                                          final isLoading = state is AuthLoading;

                                          return ProfileButton(
                                            isLoading: isLoading,
                                            isExist: true,
                                            width: 135.w,
                                            height: 56.h,
                                            onTap: isLoading ?  null : (){
                                          context.read<AuthCubit>().logout();
                                          },
                                            title: StringsManager.exit,
                                            buttonColor: Theme.of(context).colorScheme.error,
                                            titleStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                                              fontWeight: .w400,
                                              fontFamily: 'Inter',
                                            ),
                                          );
                                        },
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
                                          onTap: () {
                                            setState(() {
                                              selectedTab = 0;
                                            });

                                            context.read<WatchListCubit>().getWatchlistMovies();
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
                                          onTap: () {
                                            setState(() {
                                              selectedTab = 1;
                                            });

                                            context.read<WatchListCubit>().getHistoryMovies();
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
                      ),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      color: Theme.of(context).colorScheme.secondary,
                      child: BlocBuilder<WatchListCubit , WatchListStates>(
                        builder: (context, state) {
                          if (state.status == WatchListStatus.loading || state.status == WatchListStatus.initial) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (state.status == WatchListStatus.failure) {
                            return Center(
                              child: Text(
                                state.errorMessage ?? 'Something went wrong',
                              ),
                            );
                          }
                          if (state.movies.isEmpty) {
                            return Center(
                              child: Image.asset(
                                AssetsManager.empty,
                                width: 180.w,
                                height: 180.h,
                                fit: BoxFit.contain,
                              ),
                            );
                          }
                          return Padding(
                            padding:  REdgeInsets.symmetric(horizontal: 16.w),
                            child: MovieGridView(movies: state.movies),
                          );
                        }
                      )
                    ),
                  ),
                    ],
                  ),
                );
              },
          ),
       ),
    );
  }
}

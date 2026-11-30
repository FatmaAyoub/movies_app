import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/resources/assets_manager.dart';
import '../../../../core/resources/colors_manager.dart';
import '../tabs/browse_tab/browse_tab.dart';
import '../tabs/home_tab/home_tab.dart';
import '../tabs/profile_tab/profile_tab.dart';
import '../tabs/search_tab/search_tab.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  String? browseGenre;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeTab(
        onSeeMore: (genre) => setState(() {
          browseGenre = genre;
          selectedIndex = 2;
        }),
      ),
      const SearchTab(),
      const BrowseTab(),
      const ProfileTab(),
    ];
    return Scaffold(
      extendBody: true,
      body: tabs[selectedIndex],
      bottomNavigationBar: Container(
        margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.tertiary,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: (i) => setState(() => selectedIndex = i),
            destinations: [
              NavigationDestination(
                icon: SvgPicture.asset(
                  AssetsManager.home,
                  colorFilter: ColorFilter.mode(ColorsManager.whiteColor, BlendMode.srcIn),
                ),
                selectedIcon: SvgPicture.asset(
                  AssetsManager.home,
                  colorFilter: ColorFilter.mode(ColorsManager.primaryColor, BlendMode.srcIn),
                ),
                label: 'Home',
              ),
              NavigationDestination(
                icon: SvgPicture.asset(
                  AssetsManager.search,
                  colorFilter: ColorFilter.mode(ColorsManager.whiteColor, BlendMode.srcIn),
                ),
                selectedIcon: SvgPicture.asset(
                  AssetsManager.search,
                  colorFilter: ColorFilter.mode(ColorsManager.primaryColor, BlendMode.srcIn),
                ),
                label: 'Search',
              ),
              NavigationDestination(
                icon: SvgPicture.asset(
                  AssetsManager.browse,
                  colorFilter: ColorFilter.mode(ColorsManager.whiteColor, BlendMode.srcIn),
                ),
                selectedIcon: SvgPicture.asset(
                  AssetsManager.browse,
                  colorFilter: ColorFilter.mode(ColorsManager.primaryColor, BlendMode.srcIn),
                ),
                label: 'Browse',
              ),
              NavigationDestination(
                icon: SvgPicture.asset(
                  AssetsManager.profile,
                  colorFilter: ColorFilter.mode(ColorsManager.whiteColor, BlendMode.srcIn),
                ),
                selectedIcon: SvgPicture.asset(
                  AssetsManager.profile,
                  colorFilter: ColorFilter.mode(ColorsManager.primaryColor, BlendMode.srcIn),
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}


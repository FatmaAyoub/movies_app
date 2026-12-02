import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/entities/genre_entity.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/widgets/genre_tab_item.dart';

class GenreTabBar extends StatefulWidget {
  final List<GenreEntity> genres;
  final ValueChanged<GenreEntity> onGenreSelected;
  const GenreTabBar({super.key,required this.genres,required this.onGenreSelected});

  @override
  State<GenreTabBar> createState() => _GenreTabBarState();
}

class _GenreTabBarState extends State<GenreTabBar> {
  int selectedIndex =0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: widget.genres.length,
        separatorBuilder: (context, index) => SizedBox(width: 8.w,),
          itemBuilder: (context, index) {
            return GenreTabItem(
                genre: widget.genres[index].name,
                isSelected: selectedIndex == index,
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                  widget.onGenreSelected(widget.genres[index]);
                },
            );
          },
      ),
    );
  }
}

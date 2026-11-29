import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/assets_manager.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

class AvatarPicker extends StatefulWidget {
  const AvatarPicker({super.key, required this.onChanged});

  /// بيرجّع index الأفاتار المختار (0 → 8)
  final ValueChanged<int> onChanged;

  static const List<String> avatars = [
    AssetsManager.user_1,
    AssetsManager.user_2,
    AssetsManager.user_3,
    AssetsManager.user_4,
    AssetsManager.user_5,
    AssetsManager.user_6,
    AssetsManager.user_7,
    AssetsManager.user_8,
    AssetsManager.user_9,
  ];

  @override
  State<AvatarPicker> createState() => _AvatarPickerState();
}

class _AvatarPickerState extends State<AvatarPicker> {
  int _current = 1;
  late final PageController _controller =
      PageController(initialPage: _current, viewportFraction: 0.36);

  @override
  void initState() {
    super.initState();
  
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.onChanged(_current));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 150.h,
          child: PageView.builder(
            controller: _controller,
            itemCount: AvatarPicker.avatars.length,
            onPageChanged: (index) {
              setState(() => _current = index);
              widget.onChanged(index);
            },
            itemBuilder: (_, index) {
              final isSelected = index == _current;
              return Center(
                child: AnimatedScale(
                  scale: isSelected ? 1 : 0.62,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  child: Image.asset(
                    AvatarPicker.avatars[index],
                    height: 140.h,
                    fit: BoxFit.contain,
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          StringsManager.pickAvatar.tr(),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 16.sp),
        ),
      ],
    );
  }
}
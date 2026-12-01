import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/strings_manager.dart';
import '../../domain/entities/cast_entity.dart';
import 'cast_item.dart';

class CastSection extends StatelessWidget {
  final List<CastEntity> cast;
  const CastSection({super.key, required this.cast});
  @override
  Widget build(BuildContext context) {
    if (cast.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 24.h, bottom: 12.h),
          child: Text(
            StringsManager.cast,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        for (final member in cast) CastItem(cast: member),
      ],
    );
  }
}
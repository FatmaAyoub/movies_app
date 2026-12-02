import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

import '../../../../core/resources/colors_manager.dart';
import '../../data/model/onboarding_model.dart';


class OnboardingPage extends StatelessWidget {
  final OnboardingModel model;
  final bool isIntro;
  final VoidCallback onNext;
  final VoidCallback? onBack;

  const OnboardingPage({
    super.key,
    required this.model,
    required this.onNext,
    this.isIntro = false,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(model.image, fit: BoxFit.cover),
        ),
        if (isIntro)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.4, 0.75, 1],
                  colors: [
                    Colors.transparent,
                    ColorsManager.secondaryColor.withValues(alpha: 0.8),
                    ColorsManager.secondaryColor,
                  ],
                ),
              ),
            ),
          ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 24.h),
            decoration: BoxDecoration(
              color: isIntro ? Colors.transparent : ColorsManager.secondaryColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(40.r)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    model.title,
                    textAlign: TextAlign.center,
                    style: isIntro
                        ? textTheme.headlineMedium
                        : textTheme.titleMedium,
                  ),
                  if (model.description.isNotEmpty) ...[
                    SizedBox(height: 16.h),
                    Text(
                      model.description,
                      textAlign: TextAlign.center,
                      style: isIntro ? textTheme.bodyLarge : textTheme.titleSmall,
                    ),
                  ],
                  SizedBox(height: 24.h),
                  ElevatedButton(
                    onPressed: onNext,
                    child: Text(model.buttonText),
                  ),
                  if (onBack != null) ...[
                    SizedBox(height: 16.h),
                    OutlinedButton(
                      onPressed: onBack,
                      child:  Text(StringsManager.back),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
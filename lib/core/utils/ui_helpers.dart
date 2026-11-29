import 'package:flutter/material.dart';
import 'package:movies_app/core/resources/colors_manager.dart';

void showAppSnackBar(
  BuildContext context,
  String message, {
  bool isError = true,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            isError ? ColorsManager.redColor : ColorsManager.greenColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
}
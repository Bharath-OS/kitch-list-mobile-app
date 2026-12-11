import 'package:flutter_learning/core/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class AppTextStyles {
  static const TextStyle titleText = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 25,
  );
  static const TextStyle subTitleText = TextStyle(fontSize: 14);
  static const TextStyle listTitleText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle listSubtitleText = TextStyle(fontSize: 12);
  static const TextStyle buttonTextStyle = TextStyle(
    color: AppColors.white,
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle inputTextStyle = TextStyle(
    color: AppColors.inputFieldTextColor,
    fontSize: 22,
    fontWeight: FontWeight.w500,
  );
}

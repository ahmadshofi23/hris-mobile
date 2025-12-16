import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_fontweight.dart';

class CustomPrimaryButton extends StatelessWidget {
  const CustomPrimaryButton({
    super.key,
    required this.textTheme,
    required this.title,
    this.onTap,
  });

  final TextTheme textTheme;
  final VoidCallback? onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48.h,
        decoration: BoxDecoration(
          color: AppColors.primary500,
          borderRadius: BorderRadius.circular(50.r),
          boxShadow: [
            BoxShadow(
              blurRadius: 1,
              color: AppColors.primary800,
              offset: Offset(0, -0.5),
              spreadRadius: 0.5,
            ),
          ],
          border: Border.all(color: AppColors.primary400),
        ),
        child: Center(
          child: Text(
            'Clock In',
            style: textTheme.labelLarge?.copyWith(
              color: AppColors.white,
              fontWeight: AppFontWeight.medium,
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_fontweight.dart';

class ItemCardTotalWorking extends StatelessWidget {
  const ItemCardTotalWorking({
    super.key,
    required this.prefixIcons,
    required this.textTheme,
    required this.title,
    required this.value,
  });

  final String prefixIcons;
  final TextTheme textTheme;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.primary100,
        border: Border.all(color: AppColors.gray50),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                '$prefixIcons/ic_clock.svg',
                height: 16,
                width: 16,
              ),
              SizedBox(width: 4.w),
              Text(
                title,
                style: textTheme.labelMedium?.copyWith(
                  color: AppColors.gray400,
                  fontWeight: AppFontWeight.medium,
                ),
              ),
            ],
          ),
          Text(
            '$value Hrs',
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.black,
              fontWeight: AppFontWeight.regular,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_fontweight.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({
    super.key,
    required this.textTheme,
    required this.prefixImages,
  });

  final TextTheme textTheme;
  final String prefixImages;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 28.h),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 18.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Work Summary',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: AppFontWeight.semiBold,
                ),
              ),
              Text(
                'Today task & presence activity',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.white,
                  fontWeight: AppFontWeight.medium,
                ),
              ),
            ],
          ),
          Spacer(),
          Image.asset('$prefixImages/img_cctv.png', height: 85.h),
        ],
      ),
    );
  }
}

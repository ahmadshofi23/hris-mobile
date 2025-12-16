import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_fontweight.dart';

class ItemCardMeeting extends StatelessWidget {
  const ItemCardMeeting({
    super.key,
    required this.prefixIcons,
    required this.textTheme,
  });

  final String prefixIcons;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.h),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        border: Border.all(color: AppColors.gray200),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    "$prefixIcons/ic_video.svg",
                    width: 24.h,
                    height: 24.h,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    'Townhall Metting',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: AppFontWeight.medium,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Row(
                    children: List.generate(
                      3,
                      (index) => Container(
                        width: 24.h,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: AppColors.gray600,
                          borderRadius: BorderRadius.circular(50.r),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 4),
                  Text(
                    '+3',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: AppFontWeight.medium,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    "$prefixIcons/ic_clock.svg",
                    height: 16.h,
                    width: 16.h,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '01:30 AM - 02:00 AM',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.gray500,
                      fontWeight: AppFontWeight.medium,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.primary600,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  'Join Meet',
                  style: textTheme.labelSmall?.copyWith(
                    fontWeight: AppFontWeight.medium,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

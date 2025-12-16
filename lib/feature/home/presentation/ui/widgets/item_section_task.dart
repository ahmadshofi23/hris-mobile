import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_fontweight.dart';

class ItemSectionTask extends StatelessWidget {
  const ItemSectionTask({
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
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                "$prefixIcons/ic_wire.svg",
                height: 24.h,
                width: 24.h,
              ),
              SizedBox(width: 6.w),
              Text(
                'Wiring Dashboard Analytic',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: AppFontWeight.medium,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.gray100,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        "$prefixIcons/ic_clock.svg",
                        height: 10.h,
                        width: 10.h,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'In Progress',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.gray600,
                          fontWeight: AppFontWeight.medium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 6.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.error500,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      "$prefixIcons/ic_flag.svg",
                      height: 10.h,
                      width: 10.h,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'High',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: AppFontWeight.medium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            height: 4.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.gray200,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: Container(
              height: 4.h,
              width: 5,
              decoration: BoxDecoration(
                color: AppColors.primary600,
                borderRadius: BorderRadius.circular(100.r),
              ),
            ),
          ),
          SizedBox(height: 16.h),

          Row(
            children: [
              Row(
                children: List.generate(
                  3,
                  (index) => Container(
                    height: 24.h,
                    width: 24.h,
                    decoration: BoxDecoration(
                      color: AppColors.primary600,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                ),
              ),
              Spacer(),
              Row(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        "$prefixIcons/ic_calendar.svg",
                        height: 16.h,
                        width: 16.h,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        '27 April',
                        style: textTheme.bodySmall?.copyWith(
                          fontWeight: AppFontWeight.medium,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 30.w),
                  Row(
                    children: [
                      SvgPicture.asset(
                        "$prefixIcons/ic_message.svg",
                        height: 16.h,
                        width: 16.h,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        '2',
                        style: textTheme.bodySmall?.copyWith(
                          fontWeight: AppFontWeight.medium,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

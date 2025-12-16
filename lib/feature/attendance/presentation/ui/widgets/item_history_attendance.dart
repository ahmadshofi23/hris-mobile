import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_fontweight.dart';
import 'package:hris_mobile/shared/widgets/custom_card.dart';

class ItemHistoryAttendance extends StatelessWidget {
  const ItemHistoryAttendance({super.key, required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '27 September 2024',
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: AppFontWeight.semiBold,
              color: AppColors.black,
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.primary100,
              border: Border.all(color: AppColors.gray50),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Hours',
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.gray400,
                          fontWeight: AppFontWeight.medium,
                        ),
                      ),
                      Text(
                        '08:00:00 Hrs',
                        style: textTheme.bodyLarge?.copyWith(
                          color: AppColors.black,
                          fontWeight: AppFontWeight.regular,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 40.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Clock in & Out',
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.gray400,
                          fontWeight: AppFontWeight.medium,
                        ),
                      ),
                      Text(
                        '09:00 AM  — 05:00 PM',
                        style: textTheme.bodyLarge?.copyWith(
                          color: AppColors.black,
                          fontWeight: AppFontWeight.regular,
                        ),
                        softWrap: true,
                        overflow: TextOverflow.visible,
                        maxLines: null, // biar bisa memecah baris tanpa batas
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hris_mobile/feature/attendance/presentation/ui/widgets/item_card_total_working.dart';
import 'package:hris_mobile/feature/attendance/presentation/ui/widgets/item_history_attendance.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_fontweight.dart';
import 'package:hris_mobile/shared/widgets/custom_card.dart';
import 'package:hris_mobile/shared/widgets/custom_primary_button.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final prefixImage = 'assets/images';
    final prefixIcons = 'assets/icons';
    return Scaffold(
      backgroundColor: AppColors.primary100,
      // appBar: AppBar(backgroundColor: AppColors.primary500),
      body: Stack(
        children: [
          Container(
            height: 250.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.primary500,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24.r),
                bottomRight: Radius.circular(24.r),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(top: 70.h, left: 28.w, right: 28.w),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Let’s Clock-In!',
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.white,
                            fontWeight: AppFontWeight.medium,
                          ),
                        ),
                        Text(
                          'Don’t miss your clock in schedule',
                          style: textTheme.labelLarge?.copyWith(
                            color: AppColors.primary200,
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: Image.asset(
                        '$prefixImage/img_clock.png',
                        height: 80.h,
                        width: 80.h,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Working Hour',
                        style: textTheme.labelLarge?.copyWith(
                          color: AppColors.black,
                        ),
                      ),
                      Text(
                        'Paid Period 1 Sept 2024 - 30 Sept 2024',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.gray400,
                        ),
                      ),

                      Row(
                        children: [
                          Expanded(
                            child: ItemCardTotalWorking(
                              prefixIcons: prefixIcons,
                              textTheme: textTheme,
                              title: 'Today',
                              value: '00:00',
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: ItemCardTotalWorking(
                              title: 'This Pay Period',
                              value: '32:00',
                              prefixIcons: prefixIcons,
                              textTheme: textTheme,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 26.h),
                      CustomPrimaryButton(
                        textTheme: textTheme,
                        title: 'Clock In',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                Expanded(
                  child: ListView(
                    shrinkWrap: true,
                    children: List.generate(
                      10,
                      (index) => Padding(
                        padding: EdgeInsets.only(bottom: 20.h),
                        child: ItemHistoryAttendance(textTheme: textTheme),
                      ),
                    ),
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

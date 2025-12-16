import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hris_mobile/feature/home/presentation/ui/widgets/item_card_meeting.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_fontweight.dart';

class SectionMeeting extends StatelessWidget {
  const SectionMeeting({
    super.key,
    required this.textTheme,
    required this.prefixIcons,
  });

  final TextTheme textTheme;
  final String prefixIcons;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Today Meeting',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: AppFontWeight.semiBold,
                ),
              ),
              SizedBox(width: 4.w),
              Container(
                padding: EdgeInsets.all(2.h),
                decoration: BoxDecoration(
                  color: AppColors.primary100,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Text(
                  '2',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary500,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                ),
              ),
            ],
          ),
          Text(
            'Your schedule for the day',
            style: textTheme.bodySmall?.copyWith(color: AppColors.gray400),
          ),
          SizedBox(height: 12),
          Column(
            children: List.generate(
              2,
              (index) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: ItemCardMeeting(
                  prefixIcons: prefixIcons,
                  textTheme: textTheme,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

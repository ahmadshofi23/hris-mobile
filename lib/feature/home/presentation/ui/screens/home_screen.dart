import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hris_mobile/feature/home/presentation/ui/widgets/home_banner.dart';
import 'package:hris_mobile/feature/home/presentation/ui/widgets/section_meeting.dart';
import 'package:hris_mobile/feature/home/presentation/ui/widgets/section_task.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final prefixIcons = 'assets/icons/';
    final prefixImages = 'assets/images/';
    return Scaffold(
      backgroundColor: AppColors.backgroundPage,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              height: 44.h,
              width: 44.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50.r),
                color: AppColors.error500,
              ),
            ),
            SizedBox(width: 9.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Tonald Drump', style: textTheme.titleMedium),
                    SizedBox(width: 8.w),
                    SvgPicture.asset(
                      '$prefixIcons/ic_verify.svg',
                      height: 20.h,
                      width: 20.h,
                    ),
                  ],
                ),
                Text(
                  'Junior Full Stack Developer',
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.primary600,
                  ),
                ),
              ],
            ),
            Spacer(),
            SvgPicture.asset('$prefixIcons/ic_chat.svg'),
            SizedBox(width: 32.w),
            SvgPicture.asset('$prefixIcons/ic_notif.svg'),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        child: ListView(
          children: [
            HomeBanner(textTheme: textTheme, prefixImages: prefixImages),
            SizedBox(height: 12.h),
            SectionMeeting(textTheme: textTheme, prefixIcons: prefixIcons),
            SizedBox(height: 16.h),
            SectionTask(textTheme: textTheme, prefixIcons: prefixIcons),
          ],
        ),
      ),
    );
  }
}

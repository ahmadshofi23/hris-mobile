import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hris_mobile/feature/home/presentation/ui/screens/main_screen.dart';
import 'package:hris_mobile/shared/theme/app_theme.dart';

// import 'theme/app_theme_typography.dart'; // sudah dipakai via AppTheme

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // sesuai Figma
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',

          /// 👉 THEME + TYPOGRAPHY AKTIF DI SINI
          theme: AppTheme.light,

          home: MainScreen(),
        );
      },
    );
  }
}

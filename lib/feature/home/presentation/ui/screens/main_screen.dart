import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart' as ic_home;
import 'package:hris_mobile/feature/attendance/presentation/ui/screens/attendance_screen.dart';
import 'package:hris_mobile/feature/expanse/presentation/ui/screens/expanse_screen.dart';
import 'package:hris_mobile/feature/home/presentation/ui/screens/home_screen.dart';
import 'package:hris_mobile/feature/leave/presentation/ui/screens/leave_screen.dart';
import 'package:hris_mobile/feature/task/presentation/ui/screens/task_screen.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Daftar halaman
  final List<Widget> _pages = const [
    HomeScreen(),
    AttendanceScreen(),
    TaskScreen(),
    ExpanseScreen(),
    LeaveScreen(),
  ];
  final String prefixIcons = 'assets/icons';
  final List<String> icons = [
    'assets/icons/ic_home.svg',
    'assets/icons/ic_attendance.svg',
    'assets/icons/ic_task.svg',
    'assets/icons/ic_expanse.svg',
    'assets/icons/ic_leave.svg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        color: Colors.black,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(icons.length, (index) {
            final isActive = _currentIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex = index;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 8), // spacing dari atas
                  SvgPicture.asset(icons[index]),
                  const SizedBox(height: 4),
                  // Garis kecil di bawah icon
                  Container(
                    width: 20,
                    height: 3,
                    decoration: BoxDecoration(
                      color: isActive ? Colors.white : Colors.black,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 8), // spacing dari bawah
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

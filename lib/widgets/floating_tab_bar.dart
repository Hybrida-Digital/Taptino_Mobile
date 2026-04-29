import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_strings.dart';

class FloatingTabBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const FloatingTabBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _labels = [
    AppStrings.tabHome,
    AppStrings.tabCalendar,
    AppStrings.tabActivities,
    AppStrings.tabChat,
    AppStrings.tabUser,
  ];

  static const _icons = [
    'assets/images/Home.png',
    'assets/images/Calendar.png',
    'assets/images/Activities.png',
    'assets/images/Chat.png',
    'assets/images/User.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        MediaQuery.of(context).padding.bottom,
      ),
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: AppColors.tabBar,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(5, (i) {
            final isSelected = currentIndex == i;
            final color = isSelected ? AppColors.tabSelected : AppColors.white;
            return GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 60,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ImageIcon(AssetImage(_icons[i]), size: 22, color: color),
                    const SizedBox(height: 4),
                    Text(
                      _labels[i],
                      style: TextStyle(
                        fontFamily: 'SFProText',
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

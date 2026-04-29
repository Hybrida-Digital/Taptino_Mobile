import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class WeekDaysCard extends StatelessWidget {
  const WeekDaysCard({super.key});

  static const List<String> _labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    // DateTime.weekday: 1=Monday ... 7=Sunday
    final today = DateTime.now().weekday; // 1–7

    return Container(
      width: 357,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(7, (index) {
          final dayNumber = index + 1; // 1=Mon ... 7=Sun
          final Color color;
          if (dayNumber < today) {
            color = AppColors.weekPast;
          } else if (dayNumber == today) {
            color = AppColors.weekCurrent;
          } else {
            color = AppColors.weekFuture;
          }

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _labels[index],
                style: const TextStyle(
                  fontFamily: 'SFProText',
                  fontWeight: FontWeight.w300,
                  fontSize: 13,
                  color: AppColors.darkGray,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
            ],
          );
        }),
      ),
    );
  }
}

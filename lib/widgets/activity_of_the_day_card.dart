import 'package:flutter/material.dart';
import 'package:taptino/widgets/home_taptino_recall.dart';
import '../theme/app_colors.dart';
import '../theme/app_strings.dart';

class ActivityOfTheDayCard extends StatelessWidget {
  const ActivityOfTheDayCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.weekPast,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.activityTitle,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6, height: 6),
              const Text(
                AppStrings.pianoDel,
                style: TextStyle(
                  fontFamily: 'SFProText',
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: AppColors.activityTitle,
                ),
              ),
              const Spacer(),
              Container(
                width: 60,
                height: 22,
                decoration: BoxDecoration(
                  color: AppColors.activityChipBg,
                  borderRadius: BorderRadius.circular(5),
                ),
                alignment: Alignment.center,
                child: const Text(
                  AppStrings.activityDuration,
                  style: TextStyle(
                    fontFamily: 'SFProText',
                    fontWeight: FontWeight.w800,
                    fontSize: 10,
                    color: AppColors.activityChipText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            AppStrings.ritrova,
            style: TextStyle(
              fontFamily: 'SFProText',
              fontWeight: FontWeight.w800,
              fontSize: 24,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            spacing: 8.0,
            children: [
              HomeTaptinoRecall(rectangleActive: 3),
              HomeTaptinoRecall(rectangleActive: 1),
              HomeTaptinoRecall(rectangleActive: 0),
            ],
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SizedBox(
                width: 197,
                height: 63,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    AppStrings.iniziaSessione,
                    style: TextStyle(
                      fontFamily: 'SFProText',
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

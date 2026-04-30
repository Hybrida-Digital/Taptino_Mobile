import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../viewmodels/home_viewmodel.dart';
import 'rectangle.dart';

class HomeTaptinoRecall extends StatelessWidget {
  const HomeTaptinoRecall({super.key, this.rectangleActive = 0});
  final int rectangleActive;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();

    if (vm.isLoading || vm.recall == null) {
      return Expanded(
        child: Container(
          height: 93,
          decoration: BoxDecoration(
            color: AppColors.gamePrimary,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      );
    }

    return Expanded(
      child: Container(
        height: 93,
        decoration: BoxDecoration(
          color: AppColors.gamePrimary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4.0,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4.0,
              children: [
                Rectangle(isActive: rectangleActive == 0),
                Rectangle(isActive: rectangleActive == 1),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4.0,
              children: [
                Rectangle(isActive: rectangleActive == 2),
                Rectangle(isActive: rectangleActive == 3),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

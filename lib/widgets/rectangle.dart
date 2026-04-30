import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class Rectangle extends StatelessWidget {
  const Rectangle({super.key, this.isActive = false});
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 13,
      height: 13,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isActive ? AppColors.weekCurrent : AppColors.white,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
      ),
    );
  }
}

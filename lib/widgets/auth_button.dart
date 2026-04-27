import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_strings.dart';

enum AuthButtonType { login, signup, continua, signIn }

class AuthButton extends StatelessWidget {
  final AuthButtonType type;
  final VoidCallback onPressed;

  const AuthButton({super.key, required this.type, required this.onPressed});

  String get _label => switch (type) {
    AuthButtonType.login => AppStrings.login,
    AuthButtonType.signup => AppStrings.signUp,
    AuthButtonType.continua => AppStrings.continua,
    AuthButtonType.signIn => AppStrings.signIn,
  };
  Color get _color =>
      type == AuthButtonType.login ? AppColors.secondary : AppColors.primary;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 214,
      height: 45,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 0,
        ),
        child: Text(
          _label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'login_form_screen.dart';
import '../../widgets/auth_button.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_strings.dart';

class ImpostaPasswordScreen extends StatefulWidget {
  const ImpostaPasswordScreen({super.key});

  @override
  State<ImpostaPasswordScreen> createState() => _ImpostaPasswordScreenState();
}

class _ImpostaPasswordScreenState extends State<ImpostaPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confermaController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConferma = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confermaController.dispose();
    super.dispose();
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'SFProText',
            fontWeight: FontWeight.w500,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: 322,
          height: 45,
          child: TextField(
            controller: controller,
            obscureText: obscure,
            decoration: InputDecoration(
              hintText: AppStrings.passwordHint,
              hintStyle: const TextStyle(color: AppColors.inputHint),
              filled: true,
              fillColor: AppColors.signupInputFill,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 13,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.inputHint,
                ),
                onPressed: onToggle,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Image.asset(
                        'assets/images/Vector.png',
                        width: 28,
                        height: 28,
                      ),
                    ),
                  ),
                  const Text(
                    AppStrings.impostaPasswordTitle,
                    style: TextStyle(
                      fontFamily: 'SFProText',
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),
              Center(
                child: _buildPasswordField(
                  label: AppStrings.passwordFieldLabel,
                  controller: _passwordController,
                  obscure: _obscurePassword,
                  onToggle: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: _buildPasswordField(
                  label: AppStrings.confermaPasswordLabel,
                  controller: _confermaController,
                  obscure: _obscureConferma,
                  onToggle: () =>
                      setState(() => _obscureConferma = !_obscureConferma),
                ),
              ),
              const Spacer(),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: AppStrings.signupTcText,
                        style: TextStyle(
                          fontFamily: 'SFProText',
                          fontWeight: FontWeight.w300,
                          fontSize: 12,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: AppStrings.signupTcLink,
                        style: TextStyle(
                          fontFamily: 'SFProText',
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 60),
              Center(
                child: AuthButton(
                  type: AuthButtonType.signIn,
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (_) => const LoginFormScreen(),
                      ),
                      (route) => false,
                    );
                  },
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

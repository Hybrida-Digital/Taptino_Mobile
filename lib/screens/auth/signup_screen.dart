import 'package:flutter/material.dart';
import '../../widgets/auth_button.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_strings.dart';
import 'dati_bambino_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nomeController = TextEditingController();
  final _cognomeController = TextEditingController();
  final _ruoloController = TextEditingController();
  final _codiceController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _nomeController.dispose();
    _cognomeController.dispose();
    _ruoloController.dispose();
    _codiceController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Widget _buildField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
    String? hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: hintText != null
                  ? const TextStyle(color: AppColors.inputHint)
                  : null,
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
                    'Nuovo Account',
                    style: TextStyle(
                      fontFamily: 'SFProText',
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildField(AppStrings.signupNome, _nomeController),
                      const SizedBox(height: 16),
                      _buildField(AppStrings.signupCognome, _cognomeController),
                      const SizedBox(height: 16),
                      _buildField(AppStrings.signupRuolo, _ruoloController),
                      const SizedBox(height: 16),
                      _buildField(
                        AppStrings.signupCodiceTaptino,
                        _codiceController,
                        hintText: AppStrings.signupCodiceHint,
                      ),
                      const SizedBox(height: 16),
                      _buildField(
                        AppStrings.signupEmail,
                        _emailController,
                        keyboardType: TextInputType.emailAddress,
                        hintText: AppStrings.signupEmailHint,
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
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
                  type: AuthButtonType.continua,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const DatiBambinoScreen(),
                      ),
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

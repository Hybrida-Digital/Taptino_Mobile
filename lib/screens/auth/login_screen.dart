import 'package:flutter/material.dart';
import '../../widgets/auth_button.dart';
import 'login_form_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // splash.png centrata esattamente al centro dello schermo
            Center(
              child: Image.asset(
                'assets/images/splash.png',
                width: 159,
                height: 181,
                fit: BoxFit.contain,
              ),
            ),
            // taptino + bottoni ancorati in basso
            Positioned(
              left: 0,
              right: 0,
              bottom: 80,
              child: Column(
                children: [
                  Center(
                    child: Image.asset(
                      'assets/images/taptino.png',
                      width: 131,
                      height: 30,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 80),
                  Center(
                    child: Column(
                      children: [
                        AuthButton(
                          type: AuthButtonType.login,
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const LoginFormScreen(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        AuthButton(
                          type: AuthButtonType.signup,
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const SignupScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

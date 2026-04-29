import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_strings.dart';

class DeviceCard extends StatelessWidget {
  final String nomeUser;
  final String batteria;
  final bool connesso;
  final VoidCallback? onTap;

  const DeviceCard({
    super.key,
    required this.nomeUser,
    this.batteria = AppStrings.batteria,
    this.connesso = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 357,
        height: 66,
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Device image
              Image.asset(
                'assets/images/TaptinoDevice.png',
                width: 52,
                height: 52,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 10),
              // Name + status
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppStrings.deviceName}$nomeUser',
                      style: const TextStyle(
                        fontFamily: 'SFProText',
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: connesso
                                ? AppColors.connesso
                                : AppColors.statusText,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          connesso ? AppStrings.connesso : 'Disconnesso',
                          style: const TextStyle(
                            fontFamily: 'SFProText',
                            fontWeight: FontWeight.w700,
                            fontSize: 11,
                            color: AppColors.statusText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Batteria + % + arrow ruotato
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    batteria,
                    style: const TextStyle(
                      fontFamily: 'SFProText',
                      fontWeight: FontWeight.w400,
                      fontSize: 10,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Image.asset(
                    'assets/images/Batteria.png',
                    width: 16,
                    height: 10,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 8),
                  Transform.rotate(
                    angle: 3.14159,
                    child: Image.asset(
                      'assets/images/Vector.png',
                      width: 22,
                      height: 13,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

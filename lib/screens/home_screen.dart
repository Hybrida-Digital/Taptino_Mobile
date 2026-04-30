import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_strings.dart';
import '../widgets/activity_of_the_day_card.dart';
import '../widgets/device_card.dart';
import '../widgets/week_days_card.dart';

class HomeScreen extends StatelessWidget {
  final String nomeUser;
  final String? photoUrl;

  const HomeScreen({super.key, required this.nomeUser, this.photoUrl});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Ciao, $nomeUser
                Text(
                  '${AppStrings.ciao}$nomeUser!',
                  style: const TextStyle(
                    fontFamily: 'SFProText',
                    fontWeight: FontWeight.w700,
                    fontSize: 26,
                    color: Colors.black,
                  ),
                ),
                const Spacer(),
                // Avatar circolare 41x41
                Container(
                  width: 41,
                  height: 41,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.signupInputFill,
                    image: photoUrl != null
                        ? DecorationImage(
                            image: NetworkImage(photoUrl!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: photoUrl == null
                      ? const Icon(
                          Icons.person,
                          size: 24,
                          color: AppColors.inputHint,
                        )
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 20),
            DeviceCard(nomeUser: nomeUser),
            const SizedBox(height: 16),
            const WeekDaysCard(),
            const SizedBox(height: 32),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom + 32,
                ),
                child: const ActivityOfTheDayCard(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

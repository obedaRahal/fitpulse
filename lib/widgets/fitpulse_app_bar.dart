import 'package:flutter/material.dart';
import '../branding/fitpulse_logo.dart';
import '../theme/app_theme.dart';


class FitPulseAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const FitPulseAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const FitPulseLogo(iconSize: 35),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleAvatar(
            radius: 19,
            backgroundColor:
                AppColors.primary.withValues(alpha: 0.1),
            child: IconButton(
              tooltip: 'Profile',
              padding: EdgeInsets.zero,
              onPressed: () {},
              icon: const Icon(
                Icons.person_rounded,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

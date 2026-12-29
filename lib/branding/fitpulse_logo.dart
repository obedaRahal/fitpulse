import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FitPulseLogo extends StatelessWidget {
  final double iconSize;
  final bool showText;

  const FitPulseLogo({super.key, this.iconSize = 44, this.showText = true});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                AppColors.primary,
                AppColors.secondary,
                AppColors.accent,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(iconSize * 0.3),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(
            Icons.monitor_heart_rounded,
            color: Colors.white,
            size: iconSize * 0.6,
          ),
        ),

        if (showText) ...[
          const SizedBox(width: 10),
          Text(
            'FitPulse',
            style: TextStyle(
              fontSize: iconSize * 0.5,
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.onSurface,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ],
    );
  }
}

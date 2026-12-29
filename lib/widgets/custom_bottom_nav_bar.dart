import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum NavBarStyle { floatingMinimal, gradientSporty }

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final NavBarStyle style;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    this.style = NavBarStyle.floatingMinimal,
  });

  static const _icons = [Icons.home_rounded, Icons.fitness_center_rounded];

  static const _labels = ['Home', 'Workouts'];

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case NavBarStyle.floatingMinimal:
        return _buildFloatingMinimal();

      case NavBarStyle.gradientSporty:
        return _buildGradientSporty();
    }
  }

  // 2. Floating Minimal
  Widget _buildFloatingMinimal() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 6, 10, 10),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.dark.withValues(alpha: 0.10),
            blurRadius: 25,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: List.generate(2, (index) {
          final active = selectedIndex == index;

          return Expanded(
            child: InkWell(
              onTap: () => onItemSelected(index),
              borderRadius: BorderRadius.circular(15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    curve: Curves.easeInOut,
                    duration: const Duration(milliseconds: 300),
                    width: 40,
                    height: 35,
                    decoration: BoxDecoration(
                      color: active
                          ? AppColors.primary.withValues(alpha: 0.12)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      _icons[index],
                      color: active ? AppColors.primary : AppColors.muted,
                      size: active ? 20 : 18,
                    ),
                  ),
                  //const SizedBox(height: 5),
                  Text(
                    _labels[index],
                    style: TextStyle(
                      fontSize: active ? 10 : 9,
                      fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                      color: active ? AppColors.primary : AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // 3. Gradient Sporty
  Widget _buildGradientSporty() {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary, AppColors.accent],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: List.generate(2, (index) {
          final active = selectedIndex == index;

          return Expanded(
            child: InkWell(
              onTap: () => onItemSelected(index),
              borderRadius: BorderRadius.circular(15),
              child: AnimatedContainer(
                curve: Curves.easeInOut,
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: active ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _icons[index],
                      color: active ? AppColors.primary : Colors.white,
                      size: 20,
                    ),
                    if (active) ...[
                      const SizedBox(width: 8),
                      Text(
                        _labels[index],
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

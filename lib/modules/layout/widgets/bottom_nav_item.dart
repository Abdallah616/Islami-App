import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/app_colors.dart';

BottomNavigationBarItem buildBottomNavItem({
  required SvgGenImage icon,
  required String label,
}) {
  return BottomNavigationBarItem(
    icon: icon.svg(),
    activeIcon: Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(66),
        color: AppColors.darkBlack.withValues(alpha: 0.5),
      ),
      child: icon.svg(
        width: 24,
        height: 24,
        colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
      ),
    ),
    label: label,
  );
}

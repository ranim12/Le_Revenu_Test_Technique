import 'package:flutter/material.dart';
import '../../../core/constants/assets.dart';
import '../../../core/theme/app_colors.dart';

/// AppBar personnalisée Le Revenu.
///
/// Logo centré avec carré rouge iconique, icônes recherche et notifications.
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 1,
      shadowColor: AppColors.border,
      leading: IconButton(
        icon: const Icon(Icons.notifications_none_rounded, size: 24),
        color: AppColors.primary,
        onPressed: () {},
      ),
      centerTitle: true,
      title: Image.asset(Assets.appLogo, height: 40, fit: BoxFit.contain),
      actions: [
        IconButton(
          icon: const Icon(Icons.search_rounded, size: 24),
          color: AppColors.primary,
          onPressed: () {},
        ),
      ],
    );
  }
}

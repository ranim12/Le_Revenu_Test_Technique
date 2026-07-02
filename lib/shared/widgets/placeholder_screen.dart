import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(title, style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.background,
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Text('$title - En construction', style: AppTextStyles.bodyLarge),
      ),
    );
  }
}

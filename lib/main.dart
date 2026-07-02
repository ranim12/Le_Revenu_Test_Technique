import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/main/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Barre de statut transparente pour un rendu premium.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const LeRevenuApp());
}

/// Application Le Revenu — médias spécialisé en actualité financière.
class LeRevenuApp extends StatelessWidget {
  const LeRevenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppColors.setLightTheme();

    // Met à jour la barre de statut selon le thème
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      title: 'Le Revenu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light, // Le getter recrée le thème avec les nouvelles couleurs
      home: const MainScreen(),
    );
  }
}

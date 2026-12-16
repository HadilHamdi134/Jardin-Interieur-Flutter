import 'package:flutter/material.dart';

import 'screens/onboarding_screen.dart';
import 'services/reminder_service.dart';
import 'theme/app_theme.dart';
import 'widgets/phone_frame.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jardin Intérieur',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: ReminderService.messengerKey,
      theme: buildAppTheme(),
      // Sur grand écran (Edge), l'app est centrée dans une colonne « téléphone ».
      builder: (context, child) => PhoneFrame(child: child!),
      home: const OnboardingScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class EducationHubApp extends StatelessWidget {
  const EducationHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'EducationHub',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}

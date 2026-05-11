import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/state/app_settings.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';

class EchoMindApp extends StatelessWidget {
  const EchoMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppSettings>(
      builder: (context, settings, _) {
        return MaterialApp(
          title: 'EchoMind',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: settings.themeMode,
          home: const LoginScreen(),
        );
      },
    );
  }
}

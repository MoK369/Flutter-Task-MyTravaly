import 'package:flutter/material.dart';
import 'package:my_travaly_task/core/l10n/app_localizations.dart';
import 'package:my_travaly_task/core/routing/routing.dart';
import 'package:my_travaly_task/core/themes/app_themes.dart';
import 'package:my_travaly_task/ui/login/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppThemes.lightTheme,
      themeMode: ThemeMode.light,
      locale: const Locale("en"),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      onGenerateRoute: Routing.generateRoute,
      home: const LoginScreen(),
    );
  }
}

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rumour/core/injection/injection.dart';
import 'package:rumour/core/navigation/app_router.dart';
import 'package:rumour/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Injection().inject();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Rumour',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.routerConfig,
      debugShowCheckedModeBanner: false,
    );
  }
}
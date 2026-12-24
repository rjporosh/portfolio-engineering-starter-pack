import 'package:flutter/material.dart';
import '../core/theme/siraj_theme.dart';
import '../features/home/presentation/home_page.dart';

class SirajApp extends StatelessWidget {
  const SirajApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIRAJ',
      debugShowCheckedModeBanner: false,
      theme: SirajTheme.light,
      darkTheme: SirajTheme.dark,
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}

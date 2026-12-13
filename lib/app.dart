import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/home_shell.dart';

class UniceHairApp extends StatelessWidget {
  const UniceHairApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNICE HAIR',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      builder: (context, child) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: child,
        ),
      ),
      home: const HomeShell(),
    );
  }
} 

   
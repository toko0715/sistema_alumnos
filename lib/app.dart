import 'package:flutter/material.dart';

import 'core/app_colors.dart';
import 'screens/login_page.dart';

class EscuelaApp extends StatelessWidget {
  const EscuelaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: C.bg,
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.dark(
          surface: C.surface,
          primary: C.accent,
          secondary: C.accent2,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          foregroundColor: C.text,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: C.text,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: C.card,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: C.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: C.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: C.accent, width: 1.5),
          ),
          labelStyle: const TextStyle(color: C.muted, fontSize: 13),
          hintStyle: const TextStyle(color: C.muted),
          prefixIconColor: C.muted,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

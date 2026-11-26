import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/forex_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ForexProvider(),
      child: const ValutaEduApp(),
    ),
  );
}

class ValutaEduApp extends StatelessWidget {
  const ValutaEduApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ValutaEdu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D3B66)),
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      ),
      home: const HomeScreen(),
    );
  }
}

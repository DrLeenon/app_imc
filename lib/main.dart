import 'package:app_imc/core/app_colores.dart';
import 'package:app_imc/screens/imc_home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Imc Calculator"),
          foregroundColor: AppColors.fonts,
          backgroundColor: AppColors.backgroundComponent,
        ),
        backgroundColor: AppColors.background,
        body: ImcHome(),
      ),
    );
  }
}

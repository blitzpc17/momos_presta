import 'package:flutter/material.dart';

import 'screens/loan_calculator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DiDi Préstamos - Cotizador',
      theme: ThemeData(
        primaryColor: Color(0xFF00A6E8), // Azul DiDi
        primaryColorDark: Color(0xFF0088CC), // Azul DiDi oscuro
        primaryColorLight: Color(0xFF66D1FF), // Azul DiDi claro
        colorScheme: ColorScheme.light(
          primary: Color(0xFF00A6E8),
          secondary: Color(0xFF00C853), // Verde DiDi
          background: Color(0xFFF5F5F5),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF00A6E8),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: LoanCalculator(),
    );
  }
}
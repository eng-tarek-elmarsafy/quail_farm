import 'package:farm_pulse/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const FarmPulse());
}

class FarmPulse extends StatelessWidget {
  const FarmPulse({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}


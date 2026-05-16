import 'dart:async';

import 'package:flutter/material.dart';
import 'package:saloon/constants/app_colors.dart';
import 'package:saloon/screens/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(
      Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.bottomLeft,
            end: AlignmentGeometry.bottomRight,
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),
        height: double.infinity,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Saloon App",
              style: TextStyle(color: AppColors.black, fontSize: 40),
            ),
            const SizedBox(height: 15),
            const CircularProgressIndicator(color: AppColors.surfaceColor),
          ],
        ),
      ),
    );
  }
}

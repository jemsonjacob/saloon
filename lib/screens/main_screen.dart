import 'package:flutter/material.dart';
import 'package:saloon/constants/app_colors.dart';
import 'package:saloon/screens/book_screen.dart';
import 'package:saloon/screens/home_screen.dart';
import 'package:saloon/screens/services_screen.dart';
import 'package:saloon/screens/stylist_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List pages = [
    HomeScreen(),
    ServicesScreen(),
    StylistScreen(),
    BookScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("✨ Glamour Saloon"), centerTitle: true),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        elevation: 4,
        enableFeedback: true,
        unselectedItemColor: AppColors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.ballot_outlined),
            label: 'Services',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: 'Stylist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Book',
          ),
        ],
      ),
    );
  }
}

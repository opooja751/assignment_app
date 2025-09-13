// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets.dart/screens.dart/mixer_screen.dart';
import 'package:flutter_application_1/widgets.dart/screens.dart/mixer_vip_screen.dart';
import 'package:flutter_application_1/widgets.dart/screens.dart/subscription_screen.dart';
import 'package:flutter_application_1/widgets.dart/screens.dart/upgrade_homepage_screen.dart';
import 'theme.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const AssignmentApp());
}

class AssignmentApp extends StatelessWidget {
  const AssignmentApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment App',
      theme: buildTheme(),
      debugShowCheckedModeBanner: false,
      home: const HomeNavigator(),
    );
  }
}

class HomeNavigator extends StatefulWidget {
  const HomeNavigator({super.key});
  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
  int _index = 0;
  final screens = const [
    SubscriptionScreen(),
    MixerScreen(),
    MixerVipScreen(),
    UpgradeHomepageScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.subscriptions), label: 'Sub'),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: 'Mixer'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'VIP'),
          BottomNavigationBarItem(icon: Icon(Icons.upgrade), label: 'Upgrade'),
        ],
      ),
    );
  }
}

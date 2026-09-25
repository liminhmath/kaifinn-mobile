import 'package:flutter/material.dart';
import 'package:profile/butter_fly.dart';
import 'package:profile/cake_template.dart';
import 'package:profile/cute.dart';
import 'package:profile/cute_tamplate.dart';
import 'package:profile/cutetemplate.dart';
import 'package:profile/dog_tamplate.dart';
import 'package:profile/profile.dart';
import 'package:profile/profile_test.dart';
import 'package:profile/spidermen.dart';
import 'package:profile/star_tamplate.dart';
import 'package:profile/sweet.dart';
import 'package:profile/t_flower.dart';
import 'package:profile/tamplate_cute.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(debugShowCheckedModeBanner: false, home: Spidermen() );
//   }
// }

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainFeedScreen(),
    );
  }
}

class MainFeedScreen extends StatefulWidget {
  const MainFeedScreen({super.key});

  @override
  State<MainFeedScreen> createState() => _MainFeedScreenState();
}

// All Screen on showing
class _MainFeedScreenState extends State<MainFeedScreen> {
  final List<Widget> _screens = const [
    Spidermen(),
    Cutepink(), 
    Cutetamplate(),
    MyCake(),
    MyCuteTamplate(),
    TamplateDog(),
    StarTamplate(),
    Sweet(),
    Flowertamplate(),
    Tamplatebo(),
    MyCuteTamplate(),
    ButterFly(),
    Profile(),
    ProfileTest(),
  ];
  // Build to scroll
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        scrollDirection: Axis.vertical, 
        itemCount: _screens.length,
        itemBuilder: (context, index) {
          return _screens[index];
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
//import 'screens/login_screen.dart';
//import 'screens/home_screen.dart';
//import 'screens/add_skill_screen.dart';
import 'screens/log_session_screen.dart';

void main() {
  runApp(SkillBridgeApp());
}

class SkillBridgeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LogSessionScreen(),
    );
  }
}
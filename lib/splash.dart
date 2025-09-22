import 'dart:async';
import 'package:flutter/material.dart';
import 'package:note/main.dart';
import './screens/./home.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    });

    return Scaffold(
      backgroundColor: Color(0xFF4e010b),
      body: Center(
        child: Text('My Notes',
          style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

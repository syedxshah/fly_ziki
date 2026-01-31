import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/bcheck.dart';
import 'package:fly_ziki/pages/Login_page.dart';
import 'package:fly_ziki/pages/home.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  final check c = check();
  @override
  void initState()  {
    super.initState();
    
    Timer(const Duration(seconds: 2), () async {
      final a = await c.value();
      if (!mounted) return; 
      if (a == 2) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
          (rout) => false,
        );
      } else if ( a== 1){
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
          (rout) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.white),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Image.asset("assets/images/icon.png", scale: 1.0)],
        ),
      ),
    );
  }
}

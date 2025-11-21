import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mysocial/views/login_page.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState()
  {
    super.initState();
   Timer(Duration(seconds:3),(){
    Navigator.pushReplacement(context, 
    MaterialPageRoute(builder:(_)=>
    LoginPage()));
   });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF6200EE),
      body: 
      Center(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             Icon(
  CupertinoIcons.globe,
  size: 60,
  color: Colors.white,
),
               SizedBox(height: 10),
               Text(
                "MY SOCIAL",
                style: GoogleFonts.roboto(
            fontSize:40,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: -1,
          ),
                    ),
              const SizedBox(height: 20),
          ],
        ),
      )
    );
  }
}
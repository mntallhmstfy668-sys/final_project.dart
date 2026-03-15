import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();
}

class _splash_screenState extends State<splash_screen> {
  @override
  void initState() {
     super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacementNamed(context, "onboarding");
    }) ;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff54408C, ),
      body:Center(child: SizedBox(
        width: 158,
        height: 44,
        child: FadeInUp(child:Image.asset("assets/Images/Property 1=Small, Property 2=White.png"),)
      ),




      ) );
  }
}

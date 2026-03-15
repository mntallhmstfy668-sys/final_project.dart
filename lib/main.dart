import 'package:final_project_flutter/home.dart';
import 'package:final_project_flutter/profile.dart';
import 'package:final_project_flutter/signup.dart';
import 'package:final_project_flutter/splash_screen.dart';
import 'package:flutter/material.dart';

import 'cattegory.dart';
import 'login.dart';
import 'my cart.dart';
import 'notification.dart';
import 'onboarding.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute:"splash_screen" ,
        routes: {
          "splash_screen":(context)=>splash_screen(),
          "onboarding":(context)=>onboarding(),
          "logIn":(context)=>logIn(),
          "signUp":(context)=>signup(),
          "Home":(context)=>home(),
          "cattegory":(context)=>cattegory(),
          "notification":(context)=>notification(),
          "Profile":(context)=>profile(),
          "my_cart":(context)=>my_cart(),

          
        },

          theme: ThemeData(
         scaffoldBackgroundColor: Colors.white,
         brightness: Brightness.light,
       ),
      );
  }
}


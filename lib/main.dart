import 'login_screen.dart';
import 'register_screen.dart';
import 'package:flutter/material.dart';
import 'login_api_screen.dart';
import 'main_home_screen.dart';
import 'counter_app.dart';
import 'countdown_timer.dart';
import 'bmi_screen.dart';
import 'my_product.dart';
import 'news_list_screen.dart';
import 'news_detail_screen.dart';
import 'feedback_screen.dart';
import 'profile_screen.dart';
import 'myplace.dart';
import 'myclassroom.dart';
import 'myhomepage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainHomeScreen(),
      routes: {
        "/login": (context) => LoginApiScreen(onLoginSuccess: (t) {}),
        "/login_screen": (context) => LoginScreen(),
        "/register": (context) => RegisterScreen(),
        "/counter": (context) => const CounterScreen(),
        "/timer": (context) => const CountdownTimerScreen(),
        "/bmi": (context) => BMIScreen(),
        "/product": (context) => MyProduct(),
        "/news_list": (context) => NewsListScreen(),
        "/news_detail": (context) => NewsDetailScreen(article: {}),
        "/feedback": (context) => FeedbackScreen(),
        "/profile": (context) => const HomeScreen(),
        "/classroom": (context) => const MyClassroomPage(),
        "/homepage": (context) => MyHomePage(),
        "/myplace": (context) => MyPlace(),
        "/main_home": (context) => MainHomeScreen(),
      },
    );
  }
}

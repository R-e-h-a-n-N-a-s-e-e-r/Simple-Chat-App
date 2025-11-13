import 'package:chat_app/Auth/auth_gate.dart';
import 'package:chat_app/Screens/Splash%20Screen/splash_screen.dart';
import 'package:chat_app/Screens/login.dart';
import 'package:chat_app/Screens/signup.dart';
import 'package:chat_app/Utils/routes/route_names.dart';
import 'package:flutter/material.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesNames.login:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case RoutesNames.signUp:
        return MaterialPageRoute(builder: (context) => SignUp());
      case RoutesNames.splash:
        return MaterialPageRoute(builder: (context) => SplashScreen());
      case RoutesNames.authGate:
        return MaterialPageRoute(builder: (context) => AuthGate());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text('No Route Found'))),
        );
    }
  }
}

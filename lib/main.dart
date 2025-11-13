
import 'package:chat_app/Utils/Theme/light_mode.dart';
import 'package:chat_app/Utils/routes/route_names.dart';
import 'package:chat_app/Utils/routes/routes.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      initialRoute: RoutesNames.splash,
      theme: lightMode,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}

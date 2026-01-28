import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fly_ziki/pages/Login_page.dart';
import 'package:fly_ziki/pages/home.dart';
import 'package:fly_ziki/pages/register_page.dart';
import 'package:fly_ziki/utils/routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to Portrait only
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) {
    runApp(const MainApp());
  });
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,

      
      initialRoute: "/",

      routes: {
        "/": (context) => LoginPage(),
        MyRoutes.homeRoute: (context) => HomePage(),
        MyRoutes.registerRoute: (context) => RegisterPage(),
      },
    );
  }
}

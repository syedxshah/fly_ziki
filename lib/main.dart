import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fly_ziki/home/alert.dart';
import 'package:fly_ziki/home/booking.dart';
import 'package:fly_ziki/home/destination.dart';
import 'package:fly_ziki/home/schedule.dart';
import 'package:fly_ziki/home/support.dart';
import 'package:fly_ziki/pages/Login_page.dart';
import 'package:fly_ziki/pages/edit.dart';
import 'package:fly_ziki/pages/history.dart';
import 'package:fly_ziki/pages/home.dart';
import 'package:fly_ziki/pages/register_page.dart';
import 'package:fly_ziki/pages/splash.dart';
import 'package:fly_ziki/utils/routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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
      //debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,

      initialRoute: "/",

      routes: {
        "/": (context) => Splashscreen(),
        MyRoutes.loginRoute: (context) => LoginPage(),
        MyRoutes.homeRoute: (context) => HomePage(),
        MyRoutes.registerRoute: (context) => RegisterPage(),
        MyRoutes.editRoute: (context) => EditScreen(),
        MyRoutes.historyRoute: (context) => History(),
        MyRoutes.bookingRoute: (context) => Booking(),
        MyRoutes.destinationRoute: (context) => Destination(),
        MyRoutes.scheduleRoute: (context) => Schedule(),
        MyRoutes.supportRoute: (context) => Support(),
        MyRoutes.alertRoute: (context) => Alert(),
      },
    );
  }
}

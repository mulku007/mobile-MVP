import 'package:flutter/material.dart';
import 'package:mvp_blg_app/views/dashboard_view.dart';
import 'package:mvp_blg_app/views/login_view.dart';
import 'package:mvp_blg_app/views/profile_view.dart';
import 'package:mvp_blg_app/views/register_view.dart';
import 'package:mvp_blg_app/views/splash_screen/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash_screen', // SplashScreen devient la route initiale
      routes: {
        '/splash_screen': (context) => SplashScreen(),
        '/login': (context) => LoginView(),
        '/profile': (context) => ProfileView(),
        '/dashboard': (context) {
          final args = ModalRoute.of(context)!.settings.arguments as int? ?? 0;
          return DashboardView(promoteurId: args);
        },
        '/register': (context) => RegisterView(),
      },
    );
  }
}

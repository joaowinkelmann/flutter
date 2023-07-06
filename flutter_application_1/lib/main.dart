import 'package:flutter/material.dart';
import '/pages/login_page.dart';
import '/pages/home_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        colorScheme: const ColorScheme.dark(
          background: Color.fromARGB(255, 46, 39, 39)
        )
      ),
      home: const LoginPage(),
      routes: {
        HomePage.routeName: (context) => const HomePage(),
      },
    );
  }
}

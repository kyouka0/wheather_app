import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wheather_app/providers/auth_provider.dart';
import 'package:wheather_app/providers/wheather_provider.dart';
import 'package:wheather_app/screens/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => WheatherProvider()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage()),
    );
  }
}

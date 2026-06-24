import 'package:flutter/material.dart';
import 'package:preg_check_mod/features/preg/presentation/pages/preg_checkin_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: ' Pregnancy Check Module',
      theme: ThemeData(
          brightness: Brightness.light,
          primaryColor: Colors.deepPurple
      ),
      home: PregCheckinScreen(),

    );
  }
}


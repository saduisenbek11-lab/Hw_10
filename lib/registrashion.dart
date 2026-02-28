import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_8/registraishionPage.dart';

class Registrashion extends StatelessWidget{
  const Registrashion ({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Регистрация",
      home: RegistrationPage(),
    );
  }
}
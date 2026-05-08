import 'package:flutter/cupertino.dart';
import 'package:todo_telegram/screens/Login.dart';
import 'package:todo_telegram/screens/Register.dart';

class AuthPage extends StatefulWidget {
  AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isRegisterPage = false;

  void toogleScreen(){
    setState(() {
      isRegisterPage = !isRegisterPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isRegisterPage) {
      return Register(showRegisterPage: toogleScreen);
    } else {
      return Login(showRegisterPage: toogleScreen);
    }
  }
}

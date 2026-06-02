import 'package:frontend_vittles/screens/sign_up_screen.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLogin = true;
  @override
  Widget build(BuildContext context) => isLogin
      ? LoginScreen(onClickedSignUp: toggle)
      : SignUpScreen(onClickedLogIn: toggle);

  void toggle() => setState(() => isLogin = !isLogin);
}

import 'package:evely/feature/auth/register/register.dart';
import 'package:flutter/material.dart';

class splashscreen extends StatefulWidget {
  const splashscreen({super.key});

  @override
  State<splashscreen> createState() => _splashscreenState();
  late SharedPreferences sharedpref;
}

class _splashscreenState extends State<splashscreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushNamedAndRemoveUntil(
        context,
        sharedpref.getString('id') != null ? approutes.mainlayouthome : approutes.register,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Spacer(
            flex: 10,
          ),
          Image.asset('assets/images/Logo.png'),
          Spacer(
            flex: 1,
          ),
          Image.asset('assets/images/Group 2.png'),
          Spacer(
            flex: 1,
          ),
        ],
      ),
    );
  }
}

import 'package:evely/core/resourse/routesmanger/app_routes.dart';
import 'package:evely/feature/auth/login/login.dart';
import 'package:evely/feature/auth/register/register.dart';
import 'package:evely/feature/createevent/create_event.dart';
import 'package:evely/feature/layout/mainlayout.dart';
import 'package:evely/screens/splashscreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class routemanger {
  static Route? router(RouteSettings settings) {
    switch (settings.name) {
      case approutes.register:
        {
          return CupertinoPageRoute(builder: (context) => register());
        }
      case approutes.login:
        {
          return CupertinoPageRoute(builder: (context) => login());
        }
      case approutes.splash:
        {
          return CupertinoPageRoute(builder: (context) => splashscreen());
        }
      case approutes.mainlayout:
        {
          return CupertinoPageRoute(builder: (context) => mainlayout());
        }
      case approutes.createEvent:
        {
          return CupertinoPageRoute(builder: (context) => createevent());
        }

      default:
    }
  }
}

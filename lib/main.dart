import 'package:evely/config/theme/thememanger.dart';
import 'package:evely/core/resourse/routesmanger/app_routes.dart';
import 'package:evely/core/resourse/routesmanger/route.dart';
import 'package:evely/screens/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(Evely());
}

class Evely extends StatelessWidget {
  const Evely({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, child) => MaterialApp(
        locale: const Locale('en'),
        themeMode: ThemeMode.dark,
        theme: Thememanger.light,
        initialRoute: approutes.splash,
        onGenerateRoute: routemanger.router,
        debugShowCheckedModeBanner: false,
        home: const Scaffold(),
      ),
      designSize: Size(393, 841),
    );
  }
}

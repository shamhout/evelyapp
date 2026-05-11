import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class customelevatedbuttom extends StatelessWidget {
  const customelevatedbuttom(
      {super.key, required this.text, required this.onpress});
  final String text;
  final VoidCallback onpress;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
       
        ),
        onPressed: onpress,
        child: Text(text));
  }
}

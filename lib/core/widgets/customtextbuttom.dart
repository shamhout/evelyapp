// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class customtextbuttom extends StatelessWidget {
  const customtextbuttom({
    Key? key,
    required this.text,
    required this.onpress,
  }) : super(key: key);
  final String text;
  final VoidCallback onpress;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onpress,
      child: Text(
        text,
        style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: ColorsManger.Blue,
            decoration: TextDecoration.underline,
            fontStyle: FontStyle.italic,
            decorationColor: ColorsManger.Blue),
      ),
    );
  }
}

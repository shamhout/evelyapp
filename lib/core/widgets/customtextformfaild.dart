import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class customtextformfaild extends StatelessWidget {
  const customtextformfaild(
      {super.key,
      this.lebaltext,
      this.maxlines = 1,
      this.prefixsicon,
      required this.keyboardtype,
      this.sufficx,
      this.issecure = false,
      this.validator,
      this.controller,
      this.Hinttext});
  final bool issecure;
  final String? lebaltext;
  final String? Hinttext;
  final Widget? prefixsicon;
  final TextInputType keyboardtype;
  final Widget? sufficx;
  final String? Function(String?)? validator;
  final int? maxlines;
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        maxLines: maxlines,
        controller: controller,
        validator: validator,
        obscureText: issecure,
        style: GoogleFonts.inter(
            fontSize: 16.sp,
            color: ColorsManger.black,
            fontWeight: FontWeight.w400),
        keyboardType: keyboardtype,
        decoration: InputDecoration(
            hintText: Hinttext,
            suffixIcon: sufficx,
            suffixIconColor: ColorsManger.gry,
            prefixIconColor: ColorsManger.gry,
            prefixIcon: prefixsicon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(
                color: ColorsManger.gry,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: ColorsManger.gry,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: ColorsManger.gry,
              ),
            ),
            hintStyle: GoogleFonts.inter(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: ColorsManger.gry),
            labelText: lebaltext,
            labelStyle: GoogleFonts.inter(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: ColorsManger.gry)));
  }
}

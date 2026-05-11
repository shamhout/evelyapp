import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:evely/models/categoremodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class customtabitem extends StatelessWidget {
  const customtabitem(
      {super.key,
      required this.categorymodel,
      required this.selectedbackground,
      required this.unselectedbackground,
      required this.selectedfgground,
      required this.unselectedfgground,
      required this.isSelected});
  final categoryModel categorymodel;
  final Color selectedbackground;
  final Color unselectedbackground;
  final Color selectedfgground;
  final Color unselectedfgground;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(vertical: 3),
      child: Container(
        height: 40.h,
        width: 120.w,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(46.r),
            color: isSelected ? ColorsManger.Blue : ColorsManger.whiteBlue,
            border: Border.all(width: 2.w, color: selectedbackground)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              categorymodel.icon,
              color: isSelected ? selectedfgground : unselectedfgground,
            ),
            SizedBox(
              width: 8.w,
            ),
            Text(
              categorymodel.name,
              style: GoogleFonts.inter(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? selectedfgground : unselectedfgground),
            )
          ],
        ),
      ),
    );
  }
}

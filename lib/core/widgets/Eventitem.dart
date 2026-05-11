import 'package:evely/core/extentions/date_x.dart';
import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:evely/models/Eventmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class Eventitem extends StatefulWidget {
  const Eventitem({super.key, required this.event});
  final Eventmodel event;

  @override
  State<Eventitem> createState() => _EventitemState();
}

class _EventitemState extends State<Eventitem> {
  List<String> montes = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "jul",
    "Aug",
    "sep",
    "Oct",
    "Nov",
    "Dec"
  ];
  bool favourite = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.symmetric(horizontal: 10, vertical: 8),
      padding: REdgeInsets.all(8),
      width: double.infinity,
      height: 203.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: ColorsManger.Blue, width: 1.w),
          image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(widget.event.category.imagepath))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 8,
            color: ColorsManger.whiteBlue,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r)),
            child: Padding(
              padding: REdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.event.datetime.viewdaynumber.toString(),
                    style: GoogleFonts.inter(
                        fontSize: 20.sp,
                        color: ColorsManger.Blue,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    widget.event.datetime.viewmonthName,
                    style: GoogleFonts.inter(
                        fontSize: 20.sp,
                        color: ColorsManger.Blue,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: REdgeInsets.all(8.0),
            child: Card(
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: REdgeInsets.only(left: 5.0),
                      child: Text(
                        widget.event.title,
                        style: TextStyle(
                            fontSize: 14.sp, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  IconButton(
                      onPressed: () {
                        favourite = !favourite;
                        setState(() {});
                      },
                      icon: Icon(
                          favourite ? Icons.favorite : Icons.favorite_outline))
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

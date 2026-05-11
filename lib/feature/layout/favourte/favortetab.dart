import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:evely/core/widgets/Eventitem.dart';
import 'package:evely/models/Eventmodel.dart';
import 'package:evely/models/categoremodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Favourtetab extends StatelessWidget {
  const Favourtetab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(children: [
        Padding(
          padding: REdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: TextField(
            decoration: InputDecoration(
              prefixIcon: const Icon(
                Icons.search,
                color: ColorsManger.Blue,
              ),
              hintText: 'Search for Event',
              hintStyle: GoogleFonts.inter(
                  fontSize: 14.sp,
                  color: ColorsManger.Blue,
                  fontWeight: FontWeight.bold),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    14.r,
                  ),
                  borderSide: BorderSide(color: ColorsManger.Blue, width: 1.w)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    14.r,
                  ),
                  borderSide: BorderSide(color: ColorsManger.Blue, width: 1.w)),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Eventitem(
                  event: Eventmodel(
                      category: categoryModel.categories[3],
                      title: 'meetting for Updating the Development Method',
                      datetime: DateTime.now(),
                      description:
                          'meetting for Updating the Development Method'),
                );
              }),
        )
      ]),
    );
  }
}

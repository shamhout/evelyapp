import 'package:evely/core/resourse/assetsmanger.dart';
import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:evely/core/widgets/customelvevateedbuttom.dart';
import 'package:evely/core/widgets/customtabbar.dart';
import 'package:evely/core/widgets/customtextbuttom.dart';
import 'package:evely/core/widgets/customtextformfaild.dart';
import 'package:evely/models/categoremodel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class createevent extends StatefulWidget {
  const createevent({super.key});

  @override
  State<createevent> createState() => _createeventState();
}

class _createeventState extends State<createevent> {
  categoryModel selectedCategory = categoryModel.categories[0];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Create Event',
          ),
        ),
        body: Padding(
          padding: REdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: Image.asset(selectedCategory.imagepath)),
                SizedBox(
                  height: 16,
                ),
                customtabbar(
                    oncategoryitemclicked: (category) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    categories: categoryModel.categories,
                    selectedbackground: ColorsManger.Blue,
                    unselectedbackground: Colors.transparent,
                    selectedfgground: ColorsManger.whiteBlue,
                    unselectedfgground: ColorsManger.Blue),
                Text(
                  'Title',
                  style: GoogleFonts.inter(
                      fontSize: 16.sp, fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 8.h,
                ),
                customtextformfaild(
                  Hinttext: 'Event Title',
                  keyboardtype: TextInputType.text,
                  prefixsicon: Icon(Icons.edit_note_sharp),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Text(
                  'Description',
                  style: GoogleFonts.inter(
                      fontSize: 16.sp, fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 8.h,
                ),
                customtextformfaild(
                  maxlines: 5,
                  Hinttext: 'Event Description',
                  keyboardtype: TextInputType.text,
                ),
                SizedBox(
                  height: 16,
                ),
                Row(
                  children: [
                    Icon(
                      Icons.date_range_outlined,
                      color: ColorsManger.black,
                    ),
                    SizedBox(
                      width: 6.w,
                    ),
                    Text(
                      'Event date',
                      style: GoogleFonts.inter(
                          fontSize: 16.sp, fontWeight: FontWeight.w400),
                    ),
                    Spacer(),
                    customtextbuttom(
                        text: 'Choose Date',
                        onpress: () {
                          showDatePicker(
                              context: context,
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2027));
                        })
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      color: ColorsManger.black,
                    ),
                    SizedBox(
                      width: 6.w,
                    ),
                    Text(
                      'Event time',
                      style: GoogleFonts.inter(
                          fontSize: 16.sp, fontWeight: FontWeight.w400),
                    ),
                    Spacer(),
                    customtextbuttom(
                        text: 'Choose time',
                        onpress: () {
                          showTimePicker(
                              context: context, initialTime: TimeOfDay.now());
                        })
                  ],
                ),
                SizedBox(
                  height: 5.h,
                ),
                customelevatedbuttom(text: 'Create Event', onpress: () {})
              ],
            ),
          ),
        ));
  }
}

import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:evely/core/widgets/Eventitem.dart';
import 'package:evely/core/widgets/customtabbar.dart';
import 'package:evely/core/widgets/customtextformfaild.dart';
import 'package:evely/models/Eventmodel.dart';
import 'package:evely/models/categoremodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class hometab extends StatefulWidget {
  const hometab({super.key});

  @override
  State<hometab> createState() => _hometabState();
}

class _hometabState extends State<hometab> {
  int selectedindex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: REdgeInsets.symmetric(horizontal: 8, vertical: 16),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16.r),
              bottomRight: Radius.circular(16.r),
            ),
          ),
          child: SafeArea(
            left: false,
            bottom: false,
            right: false,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Column(
                      children: [
                        Text('welcome Back✨',
                            style: Theme.of(context).textTheme.headlineSmall),
                        Text('Moo saad',
                            style: Theme.of(context).textTheme.headlineLarge),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on,
                              color: ColorsManger.whiteBlue,
                            ),
                            Text('Cairo,Egypt',
                                style:
                                    Theme.of(context).textTheme.headlineSmall),
                          ],
                        )
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.light_mode),
                      color: ColorsManger.whiteBlue,
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          child: Text('en',
                              style:
                                  Theme.of(context).textTheme.headlineMedium),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 12.h,
                ),
                customtabbar(
                  categories: categoryModel.categorieswithall,
                  selectedbackground: ColorsManger.whiteBlue,
                  unselectedbackground: Colors.transparent,
                  selectedfgground: ColorsManger.whiteBlue,
                  unselectedfgground: ColorsManger.Blue,
                ),
              ],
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
        ),
      ],
    );
  }
}

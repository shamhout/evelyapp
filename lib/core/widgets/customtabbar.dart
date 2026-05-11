import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:evely/feature/layout/home/customtabitem.dart';
import 'package:evely/models/categoremodel.dart';
import 'package:flutter/material.dart';

class customtabbar extends StatefulWidget {
  const customtabbar(
      {super.key,
      required this.categories,
      required this.selectedbackground,
      required this.unselectedbackground,
      required this.selectedfgground,
      required this.unselectedfgground,
      this.oncategoryitemclicked});
  final List<categoryModel> categories;
  final Color selectedbackground;
  final Color unselectedbackground;
  final Color selectedfgground;
  final Color unselectedfgground;
  final void Function(categoryModel category)? oncategoryitemclicked;

  @override
  State<customtabbar> createState() => _customtabbarState();
}

class _customtabbarState extends State<customtabbar> {
  int selectedindex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.categories.length,
      child: TabBar(
          dividerColor: Colors.transparent,
          indicatorColor: Colors.transparent,
          onTap: (index) {
            widget.oncategoryitemclicked?.call(widget.categories[index]);
            setState(() {
              selectedindex = index;
            });
          },
          labelColor: ColorsManger.whiteBlue,
          isScrollable: true,
          tabs: widget.categories
              .map((category) => customtabitem(
                    categorymodel: category,
                    selectedbackground: widget.selectedbackground,
                    selectedfgground: widget.selectedfgground,
                    unselectedbackground: widget.unselectedbackground,
                    unselectedfgground: widget.unselectedfgground,
                    isSelected:
                        selectedindex == widget.categories.indexOf(category),
                  ))
              .toList()),
    );
  }
}

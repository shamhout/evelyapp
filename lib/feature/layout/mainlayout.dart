import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:evely/core/resourse/routesmanger/app_routes.dart';
import 'package:evely/feature/layout/favourte/favortetab.dart';
import 'package:evely/feature/layout/home/hometab.dart';
import 'package:evely/feature/layout/map/maptab.dart';
import 'package:evely/feature/layout/profile/profiletab.dart';
import 'package:flutter/material.dart';

class mainlayout extends StatefulWidget {
  const mainlayout({super.key});

  @override
  State<mainlayout> createState() => _mainlayoutState();
}

class _mainlayoutState extends State<mainlayout> {
  List<Widget> tabs = [hometab(), maptab(), Favourtetab(), profiletab()];
  int selectedindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: _floatingActionButton(),
        body: tabs[selectedindex],
        bottomNavigationBar: _bottomNavigationBar());
  }

  BottomNavigationBar _bottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: selectedindex,
      onTap: _ontap,
      selectedItemColor: ColorsManger.whiteBlue,
      unselectedItemColor: ColorsManger.whiteBlue,
      type: BottomNavigationBarType.fixed,
      backgroundColor: ColorsManger.Blue,
      items: [
        BottomNavigationBarItem(
            icon: Icon(selectedindex == 0 ? Icons.home : Icons.home_outlined),
            label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(selectedindex == 1
                ? Icons.location_on
                : Icons.location_on_outlined),
            label: 'Location'),
        BottomNavigationBarItem(
            icon: Icon(
                selectedindex == 2 ? Icons.favorite : Icons.favorite_border),
            label: 'favourte'),
        BottomNavigationBarItem(
            icon: Icon(
                selectedindex == 3 ? Icons.person : Icons.person_2_outlined),
            label: 'person'),
      ],
    );
  }

  FloatingActionButton _floatingActionButton() {
    return FloatingActionButton(
      backgroundColor: ColorsManger.Blue, // ← لون الزر نفسه
      foregroundColor: ColorsManger.whiteBlue,
      shape: StadiumBorder(side: BorderSide(color: ColorsManger.whiteBlue)),
      onPressed: () {
        Navigator.pushNamed(context, approutes.createEvent);
      },
      child: Icon(Icons.add),
    );
  }

  void _ontap(int index) {
    setState(() {
      selectedindex = index;
    });
  }
}

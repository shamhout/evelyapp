import 'package:evely/core/resourse/assetsmanger.dart';
import 'package:flutter/material.dart';

class categoryModel {
  String id;
  String name;
  IconData icon;
  String imagepath;
  categoryModel(
      {required this.id,
      required this.icon,
      required this.imagepath,
      required this.name});
  static List<categoryModel> categorieswithall = [
    categoryModel(
        id: "0",
        icon: Icons.all_inclusive_rounded,
        imagepath: "imagepath",
        name: 'All'),
    categoryModel(
        id: "1",
        icon: Icons.sports_football_rounded,
        imagepath: images.Sports,
        name: 'sports'),
    categoryModel(
        id: "2",
        icon: Icons.cake_rounded,
        imagepath: images.Birthday,
        name: 'birthday'),
    categoryModel(
        id: "3",
        icon: Icons.laptop_mac_rounded,
        imagepath: images.Metting,
        name: 'Meeting'),
    categoryModel(
        id: "4",
        icon: Icons.gamepad_rounded,
        imagepath: images.Metting,
        name: 'Gaming'),
    categoryModel(
        id: "5",
        icon: Icons.local_pizza_rounded,
        imagepath: images.eating,
        name: 'Eating'),
    categoryModel(
        id: "6",
        icon: Icons.holiday_village_rounded,
        imagepath: images.Holiday,
        name: 'Holiday'),
    categoryModel(
        id: "7",
        icon: Icons.water_drop_rounded,
        imagepath: images.Exhibition,
        name: 'Exhibition'),
    categoryModel(
        id: "8",
        icon: Icons.workspaces_rounded,
        imagepath: images.workshop,
        name: 'workshop'),
    categoryModel(
        id: "9",
        icon: Icons.book_online_rounded,
        imagepath: images.Bookclub,
        name: 'bookclub'),
  ];

  static List<categoryModel> categories = [
    categoryModel(
        id: "0",
        icon: Icons.all_inclusive_rounded,
        imagepath: "assets/images/Book Club@2x.png",
        name: 'All'),
    categoryModel(
        id: "1",
        icon: Icons.sports_football_rounded,
        imagepath: images.Sports,
        name: 'sports'),
    categoryModel(
        id: "2",
        icon: Icons.cake_rounded,
        imagepath: images.Birthday,
        name: 'birthday'),
    categoryModel(
        id: "3",
        icon: Icons.laptop_mac_rounded,
        imagepath: images.Metting,
        name: 'Meeting'),
    categoryModel(
        id: "4",
        icon: Icons.gamepad_rounded,
        imagepath: images.Metting,
        name: 'Gaming'),
    categoryModel(
        id: "5",
        icon: Icons.local_pizza_rounded,
        imagepath: images.eating,
        name: 'Eating'),
    categoryModel(
        id: "6",
        icon: Icons.holiday_village_rounded,
        imagepath: images.Holiday,
        name: 'Holiday'),
    categoryModel(
        id: "7",
        icon: Icons.water_drop_rounded,
        imagepath: images.Exhibition,
        name: 'Exhibition'),
    categoryModel(
        id: "8",
        icon: Icons.workspaces_rounded,
        imagepath: images.workshop,
        name: 'workshop'),
    categoryModel(
        id: "9",
        icon: Icons.book_online_rounded,
        imagepath: images.Bookclub,
        name: 'bookclub'),
  ];
}

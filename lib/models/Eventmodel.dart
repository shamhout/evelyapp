import 'package:evely/models/categoremodel.dart';

class Eventmodel {
  categoryModel category;
  String title;
  String description;
  DateTime datetime;
  Eventmodel({required this.category, required this.title,required this.datetime,required this.description});
}

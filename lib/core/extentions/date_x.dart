import 'package:intl/intl.dart';

extension DateExtenstion on DateTime {
  String get viewmonthName {
    DateFormat formatter = DateFormat('MMM');
    return formatter.format(this);
  }

  String get viewdaynumber {
   return  this.day.toString();
  }
}

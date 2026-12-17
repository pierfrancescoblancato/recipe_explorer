import 'package:flutter/material.dart';

void openPage(BuildContext context, String route, {Object? arguments}) {
  Navigator.pushNamed(context, route, arguments: arguments);
}

import 'package:flutter/material.dart';

extension DoubleExtensions on double {
  SizedBox get verticalSpace => SizedBox(height: this);
  SizedBox get horizontalSpace => SizedBox(width: this);
}

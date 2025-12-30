import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension NumEx on num {
  Widget get sizedH => SizedBox(height: h);
  Widget get sizedW => SizedBox(width: w);
}

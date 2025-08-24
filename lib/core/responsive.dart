
import 'package:flutter/widgets.dart';

class Breakpoints {
  static const double compact = 0;
  static const double medium = 720;
  static const double expanded = 1024;
}

extension Responsive on BuildContext {
  bool get isCompact => MediaQuery.sizeOf(this).width < Breakpoints.medium;
  bool get isMedium => MediaQuery.sizeOf(this).width >= Breakpoints.medium && MediaQuery.sizeOf(this).width < Breakpoints.expanded;
  bool get isExpanded => MediaQuery.sizeOf(this).width >= Breakpoints.expanded;
}

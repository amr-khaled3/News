import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../main.dart';

extension AppTheme on BuildContext {
  ThemeData get appTheme => Theme.of(this);
  TextTheme get appTextTheme => appTheme.textTheme;
}

extension Nav on Widget {
  goReplace() => Navigator.pushReplacement(
    navigatorKey.currentContext!,
    MaterialPageRoute(
      builder: (context) {
        return this;
      },
    ),
  );
}

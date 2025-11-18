import 'package:cba/model/LinkModel.dart';
import 'package:flutter/material.dart';

int calculateGridColumns(BuildContext context) {
  double width = MediaQuery.sizeOf(context).width;
  const ICON_WIDTH = 200; // px

  if (width < 800.0) {
    return 3;
  } else if (width < 1000.0) {
    return 4;
  }
  return (width / ICON_WIDTH).round();
}

bool isNullOrEmptyStr(String? str) {
  return str == null || str.isEmpty;
}

bool isFormDataValid(LinkModel? lm) {
  return lm != null && !isNullOrEmptyStr(lm.name) && !isNullOrEmptyStr(lm.url);
}

Color chooseColorByStatus(int statusCode) {
  if (statusCode == 1) {
    return Colors.green;
  } else if (statusCode == 2) {
    return Colors.red;
  }
  return Colors.black;
}

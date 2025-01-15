import 'package:flutter/material.dart';

const mobileWith = 600.0; // 0 < size.width < 600
const tabletWith = 960.0; // 600 >= size.width < 960
const desktopWith = 1024.0; // size.width >= 960
const desktopWithL = 1044.0;
const desktopWith4K = 2560.0;

bool dimensionIsMobile(BuildContext context) {
  return MediaQuery.of(context).size.width < mobileWith;
}

bool dimensionIsTablet(BuildContext context) {

  return MediaQuery.of(context).size.width >= mobileWith &&
      MediaQuery.of(context).size.width < tabletWith;
}

bool dimensionIsDesktop(BuildContext context) {
  return MediaQuery.of(context).size.width >= tabletWith ;
}

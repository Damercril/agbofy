import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class IconButtonItem extends StatelessWidget {
  final String icon;
  final Color? color;
  final Color? iconcolor;
  final VoidCallback onTap;
  const IconButtonItem(
      {super.key,
      required this.icon,
      required this.color,
      required this.onTap,
      required this.iconcolor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
          margin: const EdgeInsets.only(left: 5),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: color, borderRadius: BorderRadius.circular(40)),
          child: SvgPicture.asset(
            "assets/images/${icon}",
            color: iconcolor,
            width: 16,
            height: 16,
          )),
    );
  }
}

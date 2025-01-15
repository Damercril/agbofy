import 'package:flutter/material.dart';

import '../../core/constants.dart';

class IconButtonCircle extends StatelessWidget {
  final VoidCallback onTap;
  final Color? color;
  final IconData? iconData;

  const IconButtonCircle({super.key,required this.onTap, this.color, this.iconData});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: CircleAvatar(
        radius: 15,
        backgroundColor: color ?? primaryColor,
        child: Icon(
          iconData ?? Icons.add,
          size: 20,
          color: Colors.white,
        ),
      ),
    );
  }
}

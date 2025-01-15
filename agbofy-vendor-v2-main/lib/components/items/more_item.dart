import 'package:flutter/material.dart';

class MoreItem extends StatelessWidget {
  final VoidCallback? onTap;

  const MoreItem({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: 16,
          height: 16,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.black87, borderRadius: BorderRadius.circular(40)),
          // ignore: prefer_const_constructors
          child: Icon(
            Icons.more_horiz,
            color: Colors.white,
            size: 14,
          )),
    );
  }
}

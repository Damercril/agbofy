import 'package:flutter/material.dart';

import '../../core/constants.dart';

class TitleWidget extends StatelessWidget {
  final String title;

  const TitleWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: const EdgeInsets.all(6),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      alignment: Alignment.center,
      constraints: BoxConstraints(minWidth: MediaQuery.of(context).size.width / 8),
      decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(40),
          shape: BoxShape.rectangle),
      child: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

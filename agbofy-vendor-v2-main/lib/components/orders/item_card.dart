import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants.dart';

class ItemCard extends StatelessWidget {
  final Item data;

  const ItemCard({super.key, required this.data,});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18.0,
            backgroundColor: primaryColor,
            child: SvgPicture.asset(
              "assets/images/${data.icon}",
              color: Colors.white,
              width: 12,
              height: 12,
            ),
          ),
          const SizedBox(width: 10.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  data.title,
                  style: Theme.of(context).textTheme.labelLarge!,
                ),
                Text(
                  data.text1,
                 // softWrap: true, // Permet le retour à la ligne
                  maxLines: 2, // Définit le nombre maximum de lignes
                  overflow: TextOverflow.ellipsis,

                  style: Theme.of(context).textTheme.labelSmall!,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

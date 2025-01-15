import 'package:flutter/material.dart';

import '../core/constants.dart';

class TopBarAdd extends StatelessWidget {
  final String? title;
  final VoidCallback? onTap;

  const TopBarAdd({
    Key? key,
    this.onTap,
    this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      margin: EdgeInsets.symmetric(vertical: SIZE, horizontal: SIZE),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(20),
        ),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(
              Icons.arrow_back,
              size: 30.0,
            ),
          ),
           Expanded(
            child: Text(
              "${this.title ?? 'Ajouter un livreur'}",
              style:
                  TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

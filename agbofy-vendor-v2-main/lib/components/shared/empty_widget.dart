import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyWidget extends StatelessWidget {
  var emptyText;
  bool loading;

  EmptyWidget(
      {Key? key, this.emptyText = "Aucune activité", this.loading = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.width / 2,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          loading
              ? Lottie.asset(
                  "assets/animations/95728-loading-19.zip",
                  width: 40,
                )
              : Icon(
                  Icons.hourglass_empty,
                  size: 30,
                  color: Colors.grey.shade400,
                ),
          Text(
            "$emptyText",
            style: TextStyle(
              color: Colors.grey.shade400,
              fontWeight: FontWeight.w400,
            ),
          )
        ],
      ),
    );
  }
}

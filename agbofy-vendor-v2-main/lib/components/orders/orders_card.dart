import 'package:agbofy_merchant_app/components/items/more_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/constants.dart';

class OrdersCard extends StatelessWidget {
  final int index;
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  OrdersCard({
    Key? key,
    required this.index,
    required this.data,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Color> lististColors = [
      const Color.fromARGB(255, 222, 210, 255),
      Color.fromARGB(255, 255, 183, 183),
      const Color.fromARGB(255, 255, 238, 178),
    ];
    final List<String> lististIcons = [
      "Paper.svg",
      "PaperFail.svg",
      "Profile.svg",
    ];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width / 6,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black.withOpacity(0.1)),
            borderRadius: const BorderRadius.all(
              Radius.circular(10),
            ),
            color: const Color.fromARGB(255, 250, 239, 233)),
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Align(alignment: Alignment.centerRight, child: MoreItem()),
            Row(
              children: [
                RotatedBox(
                    quarterTurns: 3,
                    child: Text(
                      "#${data["id"]}",
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: blackColor,
                          fontSize: 10),
                    )),
                Expanded(
                  flex: 3,
                  child: Container(
                    width: 60,
                    height: 70,
                    decoration: BoxDecoration(
                        color: lististColors[index % lististColors.length],
                        borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.all(10),
                    child: SvgPicture.asset(
                      "assets/images/${lististIcons[index % lististIcons.length]}",
                      color: Colors.white,
                      width: 30,
                      height: 30,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['statut'],
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                            fontSize: 10),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Text(
                        "5 fr",
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                            fontSize: 10),
                      ),
                      Text(data['contact'],
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall!
                              .copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: blackColor,
                                  fontSize: 10)),
                      Text(
                        "1 article(s)",
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                            fontSize: 10),
                      ),
                      Text(
                        data['client'],
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                            fontSize: 10),
                      )
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

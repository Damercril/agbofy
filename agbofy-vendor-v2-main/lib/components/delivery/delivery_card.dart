import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:agbofy_merchant_app/core/models/DeliveryMan.dart';
import 'package:flutter/material.dart';

class DeliveryCard extends StatelessWidget {
  final DeliveryMan data;
  final VoidCallback onTap;

  DeliveryCard({
    Key? key,
    required this.data,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            boxShadow: boxShadowSM,
            borderRadius: const BorderRadius.all(
              Radius.circular(10),
            ),
            color: Colors.white),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: data.networkImage.image,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        data.fullName,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall!
                            .copyWith(color: blackColor),
                      ),
                      const SizedBox(height: 5),
                      Text(data.phone ?? "-",
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall!
                              .copyWith(color: Colors.black26)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Consulter la fiche"),
                  style: ButtonStyle(
                    padding: const MaterialStatePropertyAll(
                      EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    ),
                    backgroundColor: MaterialStatePropertyAll(
                      primaryColor,
                    ),
                    foregroundColor: const MaterialStatePropertyAll(
                      Colors.white,
                    ),
                    textStyle: MaterialStateProperty.all(
                      const TextStyle(fontSize: 13),
                    ),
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

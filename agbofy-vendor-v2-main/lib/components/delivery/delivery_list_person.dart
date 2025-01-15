import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:agbofy_merchant_app/core/models/DeliveryMan.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DeliveryListPerson extends StatelessWidget {
  const DeliveryListPerson(
      {super.key, required this.data, required this.onTap});

  final DeliveryMan data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(14)),
          boxShadow: boxShadowSM,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundImage: data.networkImage.image,
                  radius: 35,
                ),
                const SizedBox(width: 10),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      data.fullName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium!
                          .copyWith(color: blackColor),
                    ),
                    Text(data.phone ?? "-",
                        style: Theme.of(context).textTheme.labelMedium!),
                  ],
                ))
              ],
            ),
            const SizedBox(height: 10),
            if(data.email != null || data.genderName != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                if(data.email != null)
                  ... [
                    Icon(
                      Icons.attach_email,
                      color: blackColor,
                      size: Theme.of(context).textTheme.titleMedium!.fontSize!,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(data.email ?? "-",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium!),
                    ),
                  ],

                if(data.genderName != null)...[
                  const SizedBox(width: 20),
                  Icon(
                    Icons.merge_type,
                    color: blackColor,
                    size: Theme.of(context).textTheme.titleMedium!.fontSize!,
                  ),
                  const SizedBox(width: 4),
                  Text(data.genderName ?? "-",
                      style: Theme.of(context).textTheme.labelMedium!),
                ]

              ],
            ),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: blackColor,
                  size: Theme.of(context).textTheme.labelSmall!.fontSize!,
                ),
                const SizedBox(width: 4),
                Expanded(
                    child: Text('Consulter la fichier',
                        style: Theme.of(context).textTheme.labelSmall!)),
                const SizedBox(width: 5),
                Icon(Icons.arrow_right_alt_outlined,
                    color: Theme.of(context).primaryColor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

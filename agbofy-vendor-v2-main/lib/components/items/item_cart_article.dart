import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../../core/models/Cart.dart';

class ItemCartArticle extends StatelessWidget {
  const ItemCartArticle({
    super.key,
    required this.data,
    required this.onTap,
  });

  final Cart data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.only(bottom: 3),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: boxShadowSM,
          borderRadius: const BorderRadius.all(
            Radius.circular(14),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: size.width / 6,
              width: size.width / 6,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(
                  Radius.circular(6),
                ),
                image: DecorationImage(
                  image: data.networkImage.image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.articleName?.lang ?? "-",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium!,
                  ),
                  Text(
                    "Quantité : ${data.quantity}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(color: Colors.black26),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Prix : ${data.price.toString().formatCurrency()}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(color: Colors.black26),
                  ),


                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

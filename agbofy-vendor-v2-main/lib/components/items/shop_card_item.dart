import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:flutter/material.dart';

import '../../core/models/Shop.dart';

class ShopCardItem extends StatelessWidget {
  final Shop data;
  final Function(String id) onSelectedShop;
  final Function(String id) onDeleted;

  const ShopCardItem(
      {super.key,
      required this.data,
      required this.onDeleted,
      required this.onSelectedShop});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        onSelectedShop(data.id!);
      },
      child: Container(
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          shape: BoxShape.rectangle,
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(.1),
              spreadRadius: 0,
              blurRadius: 3,
            ),
            BoxShadow(
              color: Colors.black12.withOpacity(.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(-1, -2),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                color: secondaryColor,
                image: DecorationImage(
                  fit: BoxFit.cover,
                  repeat: ImageRepeat.noRepeat,
                  image: data.networkImageShop.image,
                ),
              ),
              width: size.width / 7,
              height: size.width / 7,
            ),
            const SizedBox(height: 10),
            Text(
              data.name?.lang ?? "",
              maxLines: 1,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge!
                  .copyWith(fontSize: 17),
            ),
            const SizedBox(height: 3),
            Text(
              data.description?.lang ?? "-",
              maxLines: 1,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Colors.black26, fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}

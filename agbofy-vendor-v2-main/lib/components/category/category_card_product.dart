import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:agbofy_merchant_app/core/models/Category.dart';
import 'package:flutter/material.dart';

class CategoryCardProduct extends StatelessWidget {
  final Category data;
  final VoidCallback onTap;

  CategoryCardProduct({
    Key? key,
    required this.data,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size _size = MediaQuery.of(context).size;

    return Column(
      // crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.black12.withOpacity(.05),
          child: CircleAvatar(
            radius: 40,
            backgroundColor: Colors.transparent,
            backgroundImage: Image.network(
              data.pathImage,
              fit: BoxFit.cover,
              repeat: ImageRepeat.noRepeat,
              alignment: Alignment.center,
            ).image,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          data.name?.lang ?? "-",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .labelMedium!
              .copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Column buildColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          constraints: const BoxConstraints(maxHeight: 110),
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: boxShadowSM,
            image: DecorationImage(
              image: data.networkImage.image,
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
        Text(
          data.name?.lang ?? "-",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .labelMedium!
              .copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

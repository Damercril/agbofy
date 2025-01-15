import 'package:agbofy_merchant_app/core/models/Article.dart';
import 'package:flutter/material.dart';


class CatalogHeaderDetailProduct extends StatelessWidget {
    CatalogHeaderDetailProduct({
    super.key,
    required this.height,
    required this.width,
    required this.article,
  });

    Article? article;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height / 2.3,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(14),
        ),
        image: DecorationImage(
          image: article!.networkImage.image,
          fit: BoxFit.cover,
        ),
      ),

    );
  }
}

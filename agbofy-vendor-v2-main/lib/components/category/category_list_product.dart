import 'package:agbofy_merchant_app/core/models/Category.dart';
import 'package:flutter/material.dart';

import '../../core/constants.dart';

class CategoryListProduct extends StatelessWidget {
  const CategoryListProduct({
    super.key,
    required this.data,
    required this.onTap,
  });

  final Category data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Size _size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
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
              height: _size.width / 6,
              width: _size.width / 6,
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
                    data.name?.lang ?? "-",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium!,
                  ),
                  Text(
                    data.description?.lang ?? "-",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(color: Colors.black26),
                  ),
                  SizedBox(height: 5) ,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            data.isPublish ? Icons.public : Icons.public_off,
                            color: Colors.black26,
                            size: 12,
                          ),
                          Text(
                            data.isPublish ? "En ligne" : "Hors ligne",
                            style: TextStyle(
                              color: Colors.black26,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.timer,
                            color: Colors.black26,
                            size: 12,
                          ),
                          Text(
                            data.createdAtFormat,
                            style: TextStyle(
                              color: Colors.black26,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

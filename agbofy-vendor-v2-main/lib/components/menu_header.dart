import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../core/app_init.dart';
import '../core/constants.dart';
import '../core/models/Shop.dart';

class MenuHeader extends StatelessWidget {
  const MenuHeader({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return ValueListenableBuilder<Box<Shop>>(
      valueListenable: AppInit.hiveProfileShopBox.listenable(),
      builder: (BuildContext context, box, Widget? child) {
        Shop? shop = box.get("$storageKey$storageShopSuffix");
        if (shop == null) {
          return const SizedBox();
        }
        return SizedBox(
          height: 100,
          child: DrawerHeader(
            padding: EdgeInsets.zero,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.0),
                    color: secondaryColor,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      repeat: ImageRepeat.noRepeat,
                      image: shop.networkImageShop.image,
                    ),
                  ),
                  width: size.width / 7,
                  height: size.width / 7,
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          '${shop.name?.lang}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.start,
                        ),
                      ),
                      const Flexible(
                        child: Text(
                          'by Agbofy',
                          style: TextStyle(
                            fontSize: 14.0,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

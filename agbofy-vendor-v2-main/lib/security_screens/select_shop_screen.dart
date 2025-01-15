import 'package:agbofy_merchant_app/Listing/catalog_screen.dart';
import 'package:agbofy_merchant_app/Listing/category_screen.dart';
import 'package:agbofy_merchant_app/Listing/delivery_person_screen.dart';
import 'package:agbofy_merchant_app/agbofy/agbofy.dart';
import 'package:agbofy_merchant_app/core/router_generator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:parse_server_sdk/parse_server_sdk.dart';
import 'package:simple_grid/simple_grid.dart';

import '../core/constants.dart';

class SelectShopScreen extends AgbofyStreamScreen<List<Boutique>> {
  const SelectShopScreen({super.key});

  static AgbofyStream<List<Boutique>>? live;
  static List<Boutique>? lastValues;
  @override
  List<Boutique>? get values => lastValues;
  @override
  set values(values) {
    lastValues = values;
  }

  @override
  AgbofyStream<List<Boutique>> get initialStream =>
      (live ??= Agbofy.boutiques().live());

  @override
  Widget build(BuildContext context, value) {
    values = values;
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(bottom: SIZE),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(
                height: 128,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Flexible(
                            child: Text(
                              'Bienvenu',
                              style: TextStyle(
                                fontSize: 14.0,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Flexible(
                            child: FittedBox(
                              child: Text(
                                Agbofy.user?.get("displayName") == null ||
                                        (Agbofy.user?.get("displayName")
                                                as Object)
                                            .isEmptyOrFalse
                                    ? Agbofy.user?.get("username")
                                    : Agbofy.user?.get("displayName"),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 26.0,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 5),
                    const CircleAvatar(
                      radius: 30.0,
                      backgroundImage: AssetImage("assets/images/image1.png"),
                    ),
                  ],
                ),
              ),
            ),
            SingleChildScrollView(
              child: SpGrid(
                runAlignment: WrapAlignment.spaceBetween,
                spacing: SIZE,
                runSpacing: SIZE,
                children: List.generate(value.length + 1, (index) {
                  return SpGridItem(
                    lg: 2,
                    md: 2,
                    sm: 6,
                    xs: 6,
                    child: InkWell(
                      onTap: index == 0
                          ? () {
                              // AJOUTER ...
                            }
                          : () {
                              bool isLast =
                                  Agbofy.currentBoutique?.objectId != null &&
                                      Agbofy.currentBoutique!.objectId ==
                                          value[index - 1].objectId;
                              value[index - 1].select();
                              if (!isLast) {
                                // clean all static variables
                                // clear cache
                                CategoryScreen.lastValues = null;
                                DeliveryScreen.lastValues = null;
                                CatalogScreen.lastValues = null;
                                // close streams
                                CategoryScreen.live?.close();
                                DeliveryScreen.live?.close();
                                CatalogScreen.live?.close();
                                // clear streams
                                CategoryScreen.live = null;
                                DeliveryScreen.live = null;
                                CatalogScreen.live = null;
                              }
                              Navigator.of(context)
                                  .pushNamed(RouterGenerator.home);
                            },
                      child: Card(
                        color: index == 0 ? primarySwatchColor : secondaryColor,
                        child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: index == 0
                                ? Column(
                                    children: [
                                      Icon(Icons.add, size: 96, color: primarySwatchColor.opposite),
                                      SizedBox(
                                        height: 45,
                                        child: Text("Ajouter une boutique", textAlign: TextAlign.center,style: TextStyle(color: primarySwatchColor.opposite),)
                                      ),
                                    ],
                                  )
                                : Column(
                                    children: [
                                      value[index - 1].picture ??
                                          Icon(
                                            Icons.shopping_bag,
                                            size: 96,
                                            color: secondaryColor.opposite
                                          ),
                                      SizedBox(
                                        height: 45,
                                        child: Text(value[index - 1].name,textAlign: TextAlign.center,style: TextStyle(color: secondaryColor.opposite),)
                                      ),
                                    ],
                                  )),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

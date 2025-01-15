import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:agbofy_merchant_app/core/models/Category.dart';
import 'package:agbofy_merchant_app/core/params/CreateArticleParams.dart';
import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../../core/params/StepThreeParams.dart';

class CatalogStepThree extends StatefulWidget {
  final List<Category> categoriesItems;
  CreateArticleParams oldSelected;

  CatalogStepThree(
      {super.key, required this.categoriesItems, required this.oldSelected});

  @override
  State<CatalogStepThree> createState() => CatalogStepThreeState();
}

class CatalogStepThreeState extends State<CatalogStepThree> {
  List<Category> otherCategories = [];

  StepThreeParams get valueForm {
    return StepThreeParams(
      otherCategories: otherCategories.map((e) => e.id!).toList(),
    );
  }

  @override
  void initState() {
    otherCategories = widget.categoriesItems
        .where((element) => (widget.oldSelected.otherCategories ?? []).contains(element.id!))
        .toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            "Choisissez d'autres catégories sécondaire",
            style: Theme.of(context).textTheme.labelLarge!,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 10),
          child: SpGrid(
            spacing: 10,
            runSpacing: 10,
            crossAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.center,
            children: List.generate(
              widget.categoriesItems.length,
              (index) {
                var item = widget.categoriesItems[index];
                return SpGridItem(
                  xs: 6,
                  sm: 4,
                  child: GestureDetector(
                    onTap: () {
                      if (otherCategories.contains(item)) {
                        otherCategories.remove(item);
                      } else {
                        otherCategories.add(item);
                      }
                      setState(() {});
                    },
                    child: Container(
                      height: width / 3.5,
                      width: width / 2,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: item.networkImage.image,
                          fit: BoxFit.cover,
                        ),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(16)),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: 0,
                            top: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: width / 3.5,
                              width: width / 2,
                              decoration: const BoxDecoration(
                                color: Colors.black45,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(16),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "${item.name?.lang ?? '-'}",
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if(otherCategories.contains(item))
                          Positioned(
                            top: 5,
                            right: 5,
                            child: Icon(
                              Icons.check_circle_outline,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

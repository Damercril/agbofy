import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../core/constants.dart';

class CatalogDetailProduitWidget2 extends StatelessWidget {
  const CatalogDetailProduitWidget2({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SpGrid(
      children: [
        SpGridItem(
          lg: 12,
          order: const SpOrder(sm: 0, xs: 0, md: 0, lg: 0),
          child: Text(
            "Catégories",
            style: Theme.of(context)
                .textTheme
                .labelMedium!
                .copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        SpGridItem(
          lg: 12,
          order: const SpOrder(sm: 1, xs: 1, md: 1, lg: 1),
          child: Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categoryProduct.length,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  alignment: Alignment.center,
                  margin:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(
                      color: Colors.black26,
                    ),
                  ),
                  child: Text(
                    categoryProduct[index]['name'],
                    style: const TextStyle(
                      fontSize: 12.0,
                      color: Colors.black,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SpGridItem(
          lg: 12,
          order: const SpOrder(sm: 2, xs: 2, md: 2, lg: 2),
          child: Text(
            "Standard",
            style: Theme.of(context)
                .textTheme
                .labelMedium!
                .copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        SpGridItem(
          lg: 12,
          order: const SpOrder(sm: 3, xs: 3, md: 3, lg: 3),
          child: Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Prix",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(16),
                      ),
                      border: Border.all(
                        color: Colors.black26,
                      ),
                      color: secondaryColor,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Text("45 000 cfa")),
              ],
            ),
          ),
        ),
        SpGridItem(
          lg: 12,
          order: const SpOrder(sm: 4, xs: 4, md: 4, lg: 4),
          child: Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Stock Disponible",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(16),
                      ),
                      border: Border.all(
                        color: Colors.black26,
                      ),
                      color: secondaryColor,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Text("37")),
              ],
            ),
          ),
        ),
        SpGridItem(
          lg: 12,
          order: const SpOrder(sm: 5, xs: 5, md: 5, lg: 5),
          child: Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Devise",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(16),
                      ),
                      border: Border.all(
                        color: Colors.black26,
                      ),
                      color: secondaryColor,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Text("cfa - XOF")),
              ],
            ),
          ),
        )
      ],
    );
  }
}

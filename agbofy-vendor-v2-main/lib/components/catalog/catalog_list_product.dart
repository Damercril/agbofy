import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../core/constants.dart';
import '../../core/models/Article.dart';
import '../items/more_item.dart';

class CatalogListProduct extends StatelessWidget {
  const CatalogListProduct({
    super.key,
    required this.data,
    required this.onTap,
  });

  final Article data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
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
                    data.name?.lang ?? "-",
                    maxLines: 1,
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
                  const SizedBox(height: 5) ,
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
                            style: const TextStyle(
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
                            style: const TextStyle(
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

  Container buildContainer(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: SIZE),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Visibility(
            visible: isDesktop(context),
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(14)),
                color: Colors.white,
              ),
              margin: EdgeInsets.symmetric(horizontal: SIZE),
              child: DataTable(
                columns: [
                  DataColumn(
                      label: Text(
                    "Image",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.w900),
                  )),
                  DataColumn(
                      label: Text(
                    "Nom du Produit",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.w900),
                  )),
                  DataColumn(
                      label: Text(
                    "Catégorie",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.w900),
                  )),
                  DataColumn(
                      label: Text(
                    "Prix",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.w900),
                  )),
                  DataColumn(
                      label: Text(
                    "Etat",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.w900),
                  )),
                  DataColumn(
                      label: Text(
                    "Date de création",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.w900),
                  )),
                  const DataColumn(
                    label: MoreItem(),
                    numeric: true,
                  ),
                ],
                rows: [data].map(
                  (item) {
                    return DataRow(
                      cells: [
                        DataCell(
                          Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(6),
                                ),
                                image: DecorationImage(
                                  image: item.networkImage.image,
                                  fit: BoxFit.cover,
                                )),
                          ),
                        ),
                        DataCell(
                          Text(
                            item.name?.lang ?? "-",
                            style: Theme.of(context).textTheme.labelSmall!,
                          ),
                        ),
                        DataCell(
                          Text(
                            item.mainCategory?.name?.lang ?? "-",
                            style: Theme.of(context).textTheme.labelSmall!,
                          ),
                        ),
                        DataCell(
                          Text(
                            (item.price ?? "-").toString(),
                            style: Theme.of(context).textTheme.labelSmall!,
                          ),
                        ),
                        const DataCell(
                          CircleAvatar(
                            radius: 6.0,
                            backgroundColor: Colors.green,
                          ),
                        ),
                        DataCell(
                          Text(
                            item.createdAtFormat ?? "-",
                            style: Theme.of(context).textTheme.labelSmall!,
                          ),
                        ),
                        DataCell(
                          Align(
                            alignment: Alignment.centerRight,
                            child: MoreItem(
                              onTap: onTap,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ).toList(),
              ),
            ),
          ),
          Visibility(
            visible: !isDesktop(context),
            child: SpGrid(
              runSpacing: 10,
              spacing: 20,
              children: List.generate(
                [data].length,
                (index) => SpGridItem(
                  child: GestureDetector(
                    onTap: onTap,
                    child: Container(
                      padding: EdgeInsets.all(SIZE),
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(Radius.circular(14))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 50,
                                width: 50,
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
                              const MoreItem()
                            ],
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: Text("Nom du Produit",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 10))),
                              Expanded(
                                  child: Text(data.name?.lang ?? "-",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(fontSize: 10)))
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: Text("catégories",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 10))),
                              Expanded(
                                  child: Text(
                                      data.mainCategory?.name?.lang ?? "-",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(fontSize: 10)))
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: Text("Prix",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 10))),
                              Expanded(
                                  child: Text((data.price ?? "-").toString(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(fontSize: 10)))
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: Text("Etat",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 10))),
                              const Expanded(
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: CircleAvatar(
                                    radius: 6,
                                    backgroundColor: Colors.green,
                                  ),
                                ),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: Text("Date de reception",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 10))),
                              Expanded(
                                child: Text(
                                  data.createdAtFormat ?? "-",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(fontSize: 10),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

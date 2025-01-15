import 'package:agbofy_merchant_app/core/models/Article.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/article_bloc.dart';
import 'package:agbofy_merchant_app/core/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/catalog/catalog_header_detail_product.dart';
import '../components/shared/empty_widget.dart';
import '../core/constants.dart';

class CatalogDetailProduitScreen extends StatefulWidget {
  final String articleId;

  const CatalogDetailProduitScreen({super.key, required this.articleId});

  @override
  State<CatalogDetailProduitScreen> createState() =>
      _CatalogDetailProduitScreenState();
}

class _CatalogDetailProduitScreenState
    extends State<CatalogDetailProduitScreen> {
  bool isLoading = false;

  Article? article;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  double get height => MediaQuery.of(context).size.height;

  double get width => MediaQuery.of(context).size.width;

  @override
  Widget build(BuildContext context) {
    return BlocListener<ArticleBloc, ArticleState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is ArticleLoading;
        });
        if (state is ArticleLoadedSuccess) {
          article = state.data;
          setState(() {});
        }

        if (state is DeleteArticleSuccess) {
          scaffoldMessenger(context, state.message, color: Colors.green);
          Navigator.pop(context);
        }

        if (state is DeleteArticleError) {
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
      },
      child: RefreshIndicator(
        onRefresh: () async {
          fetchData();
        },
        child: ListView(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isLoading)
                  const LinearProgressIndicator(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                if (article == null || isLoading)
                  Center(
                    child: EmptyWidget(
                      emptyText: "Aucun catalogue trouvé",
                      loading: isLoading,
                    ),
                  ),
                if (!isLoading && article != null) ...[
                  Container(
                    padding: const EdgeInsets.all(6),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 20),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                        color: Colors.white),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Icons.arrow_back,
                            size: 30.0,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            scaffoldMessenger(
                              context,
                              "Voulez-vous vraiment supprimer ce catalogue?",
                              color: Colors.red,
                              labelAction: "Oui",
                              onPressedAction: () {
                                BlocProvider.of<ArticleBloc>(context).add(
                                    SubmitDeleteArticleEvent(
                                        id: widget.articleId));
                              },
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 6,
                            ),
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                              color: Colors.red,
                            ),
                            child: isLoading
                                ? const SizedBox(
                                    width: 10,
                                    height: 10,
                                    child: CircularProgressIndicator())
                                : const Text(
                                    "Retirer",
                                    style: TextStyle(color: Colors.white),
                                  ),
                          ),
                        )
                      ],
                    ),
                  ),
                  SpGrid(
                    alignment: WrapAlignment.center,
                    spacing: 10,
                    padding: EdgeInsets.symmetric(horizontal: SIZE),
                    children: [
                      if ((article?.images ?? []).isNotEmpty)
                        SpGridItem(
                          sm: 9,
                          xs: 12,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          aligment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                          ),
                          child: CatalogHeaderDetailProduct(
                              height: height, width: width, article: article),
                        ),
                      SpGridItem(
                        sm: 12,
                        xs: 12,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: Text(
                                "Nom du produit",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(11),
                                  ),
                                  border: Border.all(
                                    color: Colors.black26,
                                  ),
                                  color: Colors.white),
                              padding: const EdgeInsets.all(10),
                              child: Text(article?.name?.lang ?? "-"),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: 20.0, bottom: 10),
                              child: Text(
                                "Catégorie principale",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Chip(
                                label: Text(
                                    article?.mainCategory?.name?.lang ?? "",
                                    style:
                                        Theme.of(context).textTheme.labelSmall),
                                backgroundColor: Colors.transparent,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(11),
                                  side: const BorderSide(
                                    color: Colors.black26,
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),
                            if (article?.description?.lang != null &&
                                article?.description?.lang != "") ...[
                              Padding(
                                padding: const EdgeInsets.only(
                                    bottom: 10.0, top: 20),
                                child: Text(
                                  "Description du produit",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                constraints:
                                    const BoxConstraints(minHeight: 70),
                                decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(11),
                                    ),
                                    border: Border.all(
                                      color: Colors.black26,
                                    ),
                                    color: Colors.white),
                                padding: const EdgeInsets.all(10),
                                child: Text(article?.description?.lang ?? "-"),
                              ),
                            ],
                            if (article?.otherCategories != null &&
                                (article?.otherCategories ?? [])
                                    .isNotEmpty) ...[
                              Padding(
                                padding: const EdgeInsets.only(
                                    bottom: 10.0, top: 20),
                                child: Text(
                                  "Catégories",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                              ),
                              SizedBox(
                                height: 40,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount:
                                      (article?.otherCategories ?? []).length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    var item = article?.otherCategories![index];
                                    return Chip(
                                      label: Text(item?.name?.lang ?? "",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall),
                                      backgroundColor: Colors.transparent,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        side: const BorderSide(
                                            color: Colors.black26, width: .5),
                                      ),
                                    );
                                  },
                                  separatorBuilder:
                                      (BuildContext context, int index) =>
                                          const SizedBox(width: 10),
                                ),
                              ),
                            ],
                            const Divider(height: 40),
                            Container(
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Text(
                                "Autres caractéristique",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(14)),
                                border: Border.all(color: Colors.black26),
                              ),
                              child: SpGrid(
                                padding: const EdgeInsets.all(10),
                                alignment: WrapAlignment.spaceAround,
                                runSpacing: 10,
                                spacing: 10,
                                children: [
                                  SpGridItem(
                                    lg: 4,
                                    md: 4,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Text(
                                          "Prix",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium!
                                              .copyWith(
                                                  fontWeight: FontWeight.w900),
                                        ),
                                        const SizedBox(height: 10),
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                const BorderRadius.all(
                                              Radius.circular(14),
                                            ),
                                            border: Border.all(
                                              color: Colors.black26,
                                            ),
                                            color: secondaryColor,
                                          ),
                                          padding: const EdgeInsets.all(10),
                                          child: Text(
                                            "${article?.price ?? "N/A"}",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SpGridItem(
                                    lg: 4,
                                    md: 4,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Text(
                                          "Stock Disponible",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium!
                                              .copyWith(
                                                  fontWeight: FontWeight.w900),
                                        ),
                                        const SizedBox(height: 10),
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                const BorderRadius.all(
                                              Radius.circular(14),
                                            ),
                                            border: Border.all(
                                              color: Colors.black26,
                                            ),
                                            color: secondaryColor,
                                          ),
                                          padding: const EdgeInsets.all(10),
                                          child: Text(
                                            "${article?.quantity ?? 0}",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ]
              ],
            ),
          ],
        ),
      ),
    );
  }

  void fetchData() {
    BlocProvider.of<ArticleBloc>(context).add(FetchOneArticleEvent(
      id: widget.articleId,
    ));
  }
}

// SpGridItem(
//           xs: 12,
//           sm: 12,
//           md: 6,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Text(
//                 "Monnaie de la boutique",
//                 style: Theme.of(context)
//                     .textTheme
//                     .labelMedium!
//                     .copyWith(fontWeight: FontWeight.bold),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               Container(
//                 height: 40,
//                 width: widget.width,
//                 margin: EdgeInsets.only(top: 10),
//                 padding: const EdgeInsets.symmetric(
//                     horizontal: 20, vertical: 10),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.black12),
//                   color: secondaryColor,
//                   borderRadius:
//                       const BorderRadius.all(Radius.circular(14)),
//                 ),
//                 child: DropdownButtonHideUnderline(
//                   child: DropdownButton<String>(
//                     value: _deviseSelectedItem,
//                     // Élément sélectionné initialement (si applicable)
//                     onChanged: (String? newValue) {
//                       setState(() {
//                         _deviseSelectedItem = newValue;
//                       });
//                     },
//                     icon: SvgPicture.asset(
//                       "assets/images/Arrow-Down2.svg",
//                       width: 16,
//                     ),
//                     items: _dropdownDevise.map((String value) {
//                       return DropdownMenuItem<String>(
//                         value: value,
//                         child: Text(
//                           value,
//                           style: Theme.of(context)
//                               .textTheme
//                               .labelMedium!
//                               .copyWith(fontWeight: FontWeight.bold),
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),

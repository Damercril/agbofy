import 'package:agbofy_merchant_app/components/category/category_list_product.dart';
import 'package:agbofy_merchant_app/core/models/Category.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/category_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/category/category_card_product.dart';
import '../components/shared/empty_widget.dart';
import '../components/widgets/header_page_widget.dart';
import '../components/widgets/icon_button_circle.dart';
import '../components/widgets/title_widget.dart';
import '../core/constants.dart';
import '../core/dimensions.dart';
import '../core/router_generator.dart';

class CategoryScreen extends StatefulWidget {
  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  bool isListVisible = true;

  bool isLoading = false;
  List<Category> datas = [];

  @override
  void initState() {
    fetchDatas();
    super.initState();
  }

  Size get size => MediaQuery.of(context).size;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CategoryBloc, CategoryState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is CategoryLoading;
        });
        if (state is CategoriesLoaded) {
          datas = state.data;
          setState(() {});
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: datas.isNotEmpty
            ? null
            : FloatingActionButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(RouterGenerator.categoryadd);
                },
                elevation: 5,
                backgroundColor: primaryColor,
                tooltip: 'Ajouter une catégorie',
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 27,
                ),
              ),
        body: SizedBox(
          width: size.width,
          height: size.height,
          child: RefreshIndicator(
            onRefresh: () async {
              fetchDatas();
            },
            child: ListView(
              children: [
                if (isLoading)
                  const LinearProgressIndicator(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                if (datas.isEmpty || isLoading)
                  Center(
                    child: EmptyWidget(
                      emptyText: "Aucune catégorie n'a encore été crée",
                      loading: isLoading,
                    ),
                  ),
                if (!isLoading && datas.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HeaderPageWidget(
                        onDisplayList: () {
                          setState(() {
                            isListVisible = true;
                          });
                        },
                        onDisplayGrid: () {
                          setState(() {
                            isListVisible = false;
                          });
                        },
                        onSearch: (query) {},
                        children: [
                          IconButtonCircle(
                            onTap: () {
                              Navigator.of(context)
                                  .pushNamed(RouterGenerator.categoryadd);
                            },
                          ),
                          const SizedBox(width: 5),
                          const Expanded(
                            child: TitleWidget(title: "Liste des Catégories"),
                          ),
                          if (!dimensionIsMobile(context))
                            const Spacer(flex: 2),
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: SIZE),
                        child: SpGrid(
                          runAlignment: WrapAlignment.spaceBetween,
                          spacing: 10,
                          runSpacing: 10,
                          children: List.generate(
                            datas.length,
                            (index) => SpGridItem(
                              sm: 3,
                              xs: isListVisible ? 12 : 4,
                              child: isListVisible
                                  ? CategoryListProduct(
                                      data: datas[index],
                                      onTap: () {},
                                    )
                                  : CategoryCardProduct(
                                      data: datas[index],
                                      onTap: () {},
                                    ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void fetchDatas() {
    BlocProvider.of<CategoryBloc>(context).add(FetchCategoriesEvent());
  }
}

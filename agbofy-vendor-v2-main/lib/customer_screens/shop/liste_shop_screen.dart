import 'package:agbofy_merchant_app/components/shared/modals.dart';
import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:agbofy_merchant_app/core/models/Shop.dart';
import 'package:agbofy_merchant_app/core/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../components/items/shop_card_item.dart';
import '../../components/shared/empty_widget.dart';
import '../../core/router_generator.dart';
import '../../core/state_manager/bloc/manage_shop_bloc.dart';
import '../../core/state_manager/bloc/shop_bloc.dart';

class ListeShopCustomerScreen extends StatefulWidget {
  const ListeShopCustomerScreen({super.key});

  @override
  State<ListeShopCustomerScreen> createState() =>
      _ListeShopCustomerScreenState();
}

class _ListeShopCustomerScreenState extends State<ListeShopCustomerScreen> {
  bool isLoading = false;

  List<Shop> shops = [];

  @override
  void initState() {
    super.initState();
    fetchShops();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ManageShopBloc, ManageShopState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is ListShopLoading || state is DeleteShopLoading;
        });
        if (state is SelectShopLoading) {}

        if (state is ListShopLoaded) {
          shops = state.data;
          setState(() {});
        }
        if (state is DeleteShopSuccess) {
          scaffoldMessenger(context, state.message, color: Colors.green);
          fetchShops();
        }
        if (state is SelectShopSuccess) {
          BlocProvider.of<ShopBloc>(context).add(FetchProfileShopEvent());
          Navigator.popAndPushNamed(context, RouterGenerator.home);
        }

        if (state is SelectShopError) {
          Navigator.pop(context);
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
        if (state is DeleteShopError) {
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.of(context)
                  .pushNamed(RouterGenerator.createShopCustomer);
            },
            elevation: 5,
            backgroundColor: primaryColor,
            tooltip: 'Ajouter une boutique',
            child: Icon(
              Icons.add,
              color: Colors.white,
              size: 27,
            )),
        body: RefreshIndicator(
          onRefresh: () async {
            fetchShops();
          },
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /*HeaderPageWidget(
                    showDisplayMode: false,
                    showSearch: false,
                    onDisplayList: () {
                      setState(() {});
                    },
                    onDisplayGrid: () {
                      setState(() {});
                    },
                    onSearch: (query) {},
                    children: [
                      IconButtonCircle(
                        onTap: () {
                          Navigator.of(context).pushNamed(
                              RouterGenerator.createShopCustomer);
                        },
                      ),
                      const SizedBox(width: 5),
                      const Expanded(
                        child: TitleWidget(title: "Liste de mes boutiques"),
                      ),
                    ],
                  ),*/
                  if (isLoading)
                    Container(
                      // margin: const EdgeInsets.symmetric(vertical: 10),
                      child: const LinearProgressIndicator(
                        borderRadius: BorderRadius.all(Radius.circular(10.0)),
                      ),
                    ),
                  if (shops.isEmpty)
                    Center(
                      child: EmptyWidget(
                        emptyText: "Aucune boutique n'a encore été crée",
                        loading: isLoading,
                      ),
                    ),
                  if (shops.isNotEmpty)
                    SpGrid(
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(
                        shops.length,
                        (index) => SpGridItem(
                          xs: 6,
                          sm: 4,
                          md: 3,
                          child: ShopCardItem(
                            data: shops[index],
                            onSelectedShop: (id) {
                              BlocProvider.of<ManageShopBloc>(context)
                                  .add(SelectShopEvent(id: id));
                              Modals.pendingLoading(context,
                                  message:
                                      "Veuillez patientez quelque instant le temps de préparer votre environnement.");
                            },
                            onDeleted: (String id) {
                              BlocProvider.of<ManageShopBloc>(context)
                                  .add(DeleteShopEvent(id: id));
                            },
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
    );
  }

  void fetchShops() {
    BlocProvider.of<ManageShopBloc>(context).add(const FetchListShopEvent());
  }
}

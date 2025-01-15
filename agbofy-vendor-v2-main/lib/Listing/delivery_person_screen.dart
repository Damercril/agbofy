import 'package:agbofy_merchant_app/components/delivery/delivery_card.dart';
import 'package:agbofy_merchant_app/components/widgets/header_page_widget.dart';
import 'package:agbofy_merchant_app/components/widgets/icon_button_circle.dart';
import 'package:agbofy_merchant_app/components/widgets/title_widget.dart';
import 'package:agbofy_merchant_app/core/dimensions.dart';
import 'package:agbofy_merchant_app/core/models/DeliveryMan.dart';
import 'package:agbofy_merchant_app/core/router_generator.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/delivery_man_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/delivery/delivery_list_person.dart';
import '../components/shared/empty_widget.dart';
import '../core/constants.dart';

class DeliveryScreen extends StatefulWidget {
  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  bool isListVisible = true;

  bool isLoading = false;

  List<DeliveryMan> dataItems = [];

  @override
  void initState() {
    fetchDatas();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeliveryManBloc, DeliveryManState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is DeliveryManLoading;
        });

        if (state is ListDeliveryManLoaded) {
          dataItems = state.data;
          setState(() {});
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: (dataItems.isEmpty || !isLoading)
            ? null
            : FloatingActionButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(RouterGenerator.deliveryadd);
                },
                elevation: 5,
                backgroundColor: primaryColor,
                tooltip: 'Ajouter un livreur',
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 27,
                ),
              ),
        body: RefreshIndicator(
          onRefresh: () async {
            fetchDatas();
          },
          child: ListView(
            children: [
              if (isLoading)
                const LinearProgressIndicator(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
              if (dataItems.isEmpty || isLoading)
                Center(
                  child: EmptyWidget(
                    emptyText: "Aucun livreur n'a encore été crée",
                    loading: isLoading,
                  ),
                ),
              if (!isLoading && dataItems.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                        IconButtonCircle(onTap: () {
                          Navigator.of(context)
                              .pushNamed(RouterGenerator.deliveryadd);
                        }),
                        const SizedBox(width: 5),
                        const Expanded(
                          child: TitleWidget(title: "Liste livreurs"),
                        ),
                        if (!dimensionIsMobile(context)) const Spacer(flex: 2),
                      ],
                    ),
                    SpGrid(
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(
                        dataItems.length,
                        (index) => SpGridItem(
                          xs: isListVisible ? 12 : 6,
                          sm: 4,
                          aligment: Alignment.center,
                          child: isListVisible
                              ? DeliveryListPerson(
                                  data: dataItems[index],
                                  onTap: () {
                                    Navigator.of(context).pushNamed(
                                        RouterGenerator.deliverydetail,
                                    arguments: dataItems[index].id);
                                  },
                                )
                              : DeliveryCard(
                                  data: dataItems[index],
                                  onTap: () {
                                    Navigator.of(context).pushNamed(
                                        RouterGenerator.deliverydetail,
                                    arguments: dataItems[index].id);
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

  void fetchDatas() {
    BlocProvider.of<DeliveryManBloc>(context).add(FetchListDeliveryManEvent());
  }
}

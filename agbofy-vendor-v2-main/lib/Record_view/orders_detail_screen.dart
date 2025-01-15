import 'package:agbofy_merchant_app/components/items/OrderICardtem.dart';
import 'package:agbofy_merchant_app/components/shared/modals.dart';
import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:agbofy_merchant_app/core/models/Order.dart';
import 'package:agbofy_merchant_app/core/state_manager/order_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../components/items/item_cart_article.dart';
import '../components/shared/empty_widget.dart';
import '../core/enums/statusOrder.dart';

class OrdersDetailScreen extends StatefulWidget {
  final String orderId;

  const OrdersDetailScreen({super.key, required this.orderId});

  @override
  State<OrdersDetailScreen> createState() => _OrdersDetailScreenState();
}

class _OrdersDetailScreenState extends State<OrdersDetailScreen> {
  bool isLoading = false;

  Order? order;

  @override
  initState() {
    fetchData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return BlocListener<OrderBloc, OrderState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is OrderLoading;
        });

        if (state is OneOrderLoaded) {
          setState(() {
            order = state.data;
          });
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: order == null || isLoading
            ? null
            : Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (order!.deliveryMan == null &&
                      order!.statusOrderEnum != STATUS_ORDER.CANCEL &&
                      order!.statusOrderEnum != STATUS_ORDER.DELIVRED)
                    FloatingActionButton.small(
                      onPressed: () async {
                        var res = await Modals.showModalAssignDeliveryMan(
                            context,
                            order: order!);
                        if (res != null) {
                          fetchData();
                        }
                      },
                      heroTag: "deliveryMan",
                      elevation: 5,
                      backgroundColor: primaryColor,
                      tooltip: 'Assigné à un livreur',
                      child: const Icon(
                        Icons.delivery_dining,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  if (order!.statusOrderEnum == null ||
                      (order!.statusOrderEnum != STATUS_ORDER.CANCEL &&
                          order!.statusOrderEnum != STATUS_ORDER.DELIVRED)) ...[
                    const SizedBox(height: 7),
                    FloatingActionButton.small(
                      heroTag: "stateOrder",
                      onPressed: () async {
                        var res = await Modals.showModalUpdateStatusOrder(
                            context,
                            order: order!);
                        if (res != null) {
                          fetchData();
                        }
                      },
                      elevation: 5,
                      backgroundColor: primaryColor,
                      tooltip: 'Changer le statut de la commande',
                      child: const Icon(
                        CupertinoIcons.pencil,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ],
              ),
        body: RefreshIndicator(
          onRefresh: () async {
            fetchData();
          },
          child: ListView(
            children: [
              Column(
                children: [
                  if (isLoading)
                    const LinearProgressIndicator(
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    ),
                  if (order == null || isLoading)
                    Center(
                      child: EmptyWidget(
                        emptyText: "Aucune commande trouvé",
                        loading: isLoading,
                      ),
                    ),
                  if (order != null && !isLoading) ...[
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
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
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
                          Expanded(
                            child: Text(
                              "Détails de la commande",
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                          )
                        ],
                      ),
                    ),
                    OrderICardtem(
                      item: order!,
                      onPressed: (id) {},
                    ),
                    if (order?.paymentMethode != null)
                      _buildContainer(
                        label: "Méthode de paiement",
                        value: order!.paymentMethode ?? "-",
                      ),
                    if (order?.deliveryDate != null)
                      _buildContainer(
                        label: "Date de livraison",
                        value: order!.deliveryDateFormat ?? "-",
                      ),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Flexible(child: Divider()),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "Articles choisis",
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  TextStyle(color: primaryColor, fontSize: 15),
                            ),
                          ),
                          const Expanded(flex: 5, child: Divider()),
                        ],
                      ),
                    ),
                    for (var item in order!.articlesCartList!)
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: ItemCartArticle(
                          data: item,
                          onTap: () {},
                        ),
                      )
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container _buildContainer({required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(horizontal: 10).copyWith(bottom: 10),
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: boxShadowSM,
          borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "$label :",
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            "$value",
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void fetchData() {
    BlocProvider.of<OrderBloc>(context)
        .add(FetchOneOrderEvent(id: widget.orderId));
  }
}

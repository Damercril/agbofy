import 'package:agbofy_merchant_app/components/items/OrderICardtem.dart';
import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:agbofy_merchant_app/core/enums/statusOrder.dart';
import 'package:agbofy_merchant_app/core/models/Order.dart';
import 'package:agbofy_merchant_app/core/state_manager/order_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../components/shared/empty_widget.dart';

class TimeLineOrdersDetailScreen extends StatefulWidget {
  final String orderId;

  const TimeLineOrdersDetailScreen({super.key, required this.orderId});

  @override
  State<TimeLineOrdersDetailScreen> createState() => _TimeLineOrdersDetailScreenState();
}

class _TimeLineOrdersDetailScreenState extends State<TimeLineOrdersDetailScreen> {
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
      child: RefreshIndicator(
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
                  // const OrderDetailTopBar(),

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
                        if (order!.statusOrderEnum == null ||
                            (order!.statusOrderEnum != STATUS_ORDER.CANCEL &&
                                order!.statusOrderEnum !=
                                    STATUS_ORDER.DELIVRED))
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(20),
                                ),
                                color: primaryColor,
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      width: 10,
                                      height: 10,
                                      child: CircularProgressIndicator())
                                  : const Text(
                                      "Statut de la commande",
                                      style: TextStyle(color: Colors.white),
                                    ),
                            ),
                          )
                      ],
                    ),
                  ),

                  OrderICardtem(
                    item: order!,
                    onPressed: (id) {},
                  ),
                 /* Container(
                    padding: const EdgeInsets.all(10 * 2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: SpGrid(
                      runSpacing: 10,
                      spacing: 10,
                      alignment: WrapAlignment.center,
                      children: [
                        SpGridItem(
                          xs: 12,
                          sm: 12,
                          md: 8,
                          lg: 8,
                          order: const SpOrder(sm: 1, xs: 1, md: 0, lg: 0),
                          child: DetailOrderFirstPart(height: height),
                        ),
                        const SpGridItem(
                          xs: 12,
                          sm: 12,
                          md: 4,
                          lg: 4,
                          order: SpOrder(sm: 0, xs: 0, md: 0, lg: 0),
                          child: DetailOrderSecondPart(),
                        ),
                      ],
                    ),
                  )*/
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void fetchData() {
    BlocProvider.of<OrderBloc>(context)
        .add(FetchOneOrderEvent(id: this.widget.orderId));
  }
}

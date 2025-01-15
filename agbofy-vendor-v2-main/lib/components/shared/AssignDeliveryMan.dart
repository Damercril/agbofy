import 'package:agbofy_merchant_app/core/models/DeliveryMan.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/delivery_man_bloc.dart';
import 'package:agbofy_merchant_app/core/state_manager/order_bloc.dart';
import 'package:agbofy_merchant_app/core/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../core/constants.dart';
import '../../core/models/Order.dart';
import 'AppButton.dart';
import 'empty_widget.dart';
import 'modals.dart';

Color bottomSheetColor = const Color.fromRGBO(45, 43, 78, 1);

class AssignDeliveryMan extends StatefulWidget {
  final Order order;

  const AssignDeliveryMan({super.key, required this.order});

  @override
  State<AssignDeliveryMan> createState() => _AssignDeliveryManState();
}

class _AssignDeliveryManState extends State<AssignDeliveryMan> {
  Color scaffoldColor = const Color.fromRGBO(252, 251, 254, 1);

  bool isLoading = false;
  String? deliveryManId;

  List<DeliveryMan> deliveryManList = [];

  DateTime selectedDate = DateTime.now();

  bool assignDeliveryManLoading = false;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    BlocProvider.of<DeliveryManBloc>(context).add(FetchListDeliveryManEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return MultiBlocListener(
      listeners: [
        BlocListener<OrderBloc, OrderState>(
          listener: (context, state) {
            setState(() {
              assignDeliveryManLoading = state is OrderLoading;
            });
            if (state is AssignDeliveryManSuccess) {
              Navigator.pop(context, deliveryManId);
              scaffoldMessenger(context, state.message, color: Colors.green);
            }

            if (state is AssignDeliveryManError) {
              scaffoldMessenger(context, state.message, color: Colors.red);
            }
          },
        ),
        BlocListener<DeliveryManBloc, DeliveryManState>(
          listener: (context, state) {
            setState(() {
              isLoading = state is DeliveryManLoading;
            });
            if (state is ListDeliveryManLoaded) {
              deliveryManList = state.data;
              setState(() {});
            }
          },
        ),
      ],
      child: AnnotatedRegion(
        value: const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: size.width,
              constraints: BoxConstraints(
                minHeight: size.height / 1.4,
                maxHeight: size.height / 1.1,
              ),
              decoration: const ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(7),
                        margin: const EdgeInsets.only(right: 10),
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Icon(
                          Icons.close,
                          color: bottomSheetColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: Container(
                      height: size.height,
                      width: size.width,
                      padding: const EdgeInsets.all(20.0),
                      decoration: const ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(20)),
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 30),
                            child: Text(
                              "Assigner le livreur à la commande",
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600),
                            ),
                          ),
                          if (isLoading || deliveryManList.isEmpty)
                            Center(
                              child: EmptyWidget(
                                emptyText: "Aucun livreur disponible",
                                loading: isLoading,
                              ),
                            )
                          else ...[
                            GestureDetector(
                              onTap: () async {
                                DateTime? date =
                                    await Modals.showBottomModalSelectDate(
                                  context,
                                  selectedDate: selectedDate,
                                  minimumDateSelected: DateTime.now(),
                                  onDateTimeChanged: (p0) {
                                    print('p0 : $p0');
                                  },
                                );
                                if (date != null) {
                                  setState(() {
                                    selectedDate = date;
                                  });
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10.0),
                                margin: const EdgeInsets.only(bottom: 30.0),
                                color: primaryColor.shade50,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Date de la livraison :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(),
                                    ),
                                    Text(
                                      ' ${DateFormat('dd LLLL yyyy', 'fr').format(selectedDate)}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    ...deliveryManList.map(
                                      (e) => Container(
                                        padding: const EdgeInsets.all(10),
                                        margin: const EdgeInsets.only(bottom: 10),
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(10),
                                            boxShadow: boxShadowSM),
                                        child: RadioListTile<String>(
                                          value: e.id!,
                                          groupValue: deliveryManId,
                                          contentPadding: EdgeInsets.only(left: 0),
                                          fillColor: MaterialStatePropertyAll(
                                              primaryColor),
                                          title: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              CircleAvatar(
                                                radius: 20,
                                                backgroundImage:
                                                    e.networkImage.image,
                                              ),
                                              const SizedBox(width: 10),
                                              Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    e.fullName,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelMedium!
                                                        .copyWith(
                                                            color: blackColor),
                                                  ),
                                                  Text(
                                                    e.phone ?? "-",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelSmall!
                                                        .copyWith(
                                                            color: blackColor),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          onChanged: (String? value) {
                                            setState(() {
                                              deliveryManId = value;
                                            });
                                          },

                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Container(
                              width: size.width,
                              child: AppButton(
                                isLoading: isLoading || assignDeliveryManLoading,
                                onPressed: () async {
                                  if (deliveryManId == null) {
                                    scaffoldMessenger(
                                        context, "Veuillez choisir un livreur",
                                        color: Colors.red);
                                    return;
                                  }
                                  BlocProvider.of<OrderBloc>(context).add(
                                    AssignDeliveryManEvent(
                                      deliveryManId: deliveryManId!,
                                      deliveryDate:
                                          DateFormat("yyyy-MM-dd", 'fr_FR')
                                              .format(selectedDate),
                                      orderId: widget.order.id!,
                                    ),
                                  );
                                },
                                label: "Assigner ce livreur",
                              ),
                            ),
                          ]
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

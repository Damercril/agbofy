import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../core/constants.dart';
import '../../core/enums/statusOrder.dart';
import '../../core/models/Order.dart';
import '../../core/params/UpdateStatusOrderParams.dart';
import '../../core/state_manager/order_bloc.dart';
import '../../core/utils.dart';
import 'AppButton.dart';
import 'dropdown_custom.dart';
import 'modals.dart';

Color bottomSheetColor = const Color.fromRGBO(45, 43, 78, 1);

class StatusOrder {
  final String label;
  final CHANGE_STATUS_ORDER value;

  const StatusOrder({required this.label, required this.value});
}

class ChangeStatusOrder extends StatefulWidget {
  final Order order;

  const ChangeStatusOrder({super.key, required this.order});

  @override
  State<ChangeStatusOrder> createState() => _ChangeStatusOrderState();
}

class _ChangeStatusOrderState extends State<ChangeStatusOrder> {
  Color scaffoldColor = const Color.fromRGBO(252, 251, 254, 1);

  bool isLoading = false;
  DateTime selectedDate = DateTime.now();

  bool orderLoading = false;

  StatusOrder? statusOrderSelected;

  TextEditingController deliveryFeeController = TextEditingController();
  TextEditingController reasonController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  List<int> amountDeliveryFeeDisplay =
      List.generate(4, (index) => 500 + (500 * index));

  List<StatusOrder> listStatus = CHANGE_STATUS_ORDER.values
      .map((e) =>
          StatusOrder(label: Order(status: e.name).statusOrderName, value: e))
      .toList();

  int? deliveryFeeSelected;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    deliveryFeeSelected = amountDeliveryFeeDisplay[1];
    deliveryFeeController.text = deliveryFeeSelected.toString();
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
              isLoading = state is OrderLoading;
            });
            if (state is ChangerStatusSuccess) {
              Navigator.pop(context, statusOrderSelected!);
              scaffoldMessenger(context, state.message, color: Colors.green);
            }

            if (state is ChangerStatusError) {
              scaffoldMessenger(context, state.message, color: Colors.red);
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
                      child: Form(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(bottom: 30),
                              child: Text(
                                "Changer le statut de la commande",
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
                            DropdownCustom(
                              hint: "Choisis le nouveau statut",
                              items: listStatus.map((StatusOrder value) {
                                return DropdownMenuItem<StatusOrder>(
                                  value: value,
                                  child: Text(
                                    value.label,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 18),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                var status = value as StatusOrder;
                                if (status.value !=
                                    statusOrderSelected?.value) {
                                  reasonController.clear();
                                  deliveryFeeSelected = amountDeliveryFeeDisplay[1];
                                  deliveryFeeController.text = deliveryFeeSelected.toString();
                                  selectedDate = DateTime.now();
                                }
                                statusOrderSelected = status;
                                setState(() {});
                              },
                              valueSelected: statusOrderSelected,
                            ),
                            if (statusOrderSelected?.value ==
                                CHANGE_STATUS_ORDER.CANCEL)
                              _formCancelOrder(),
                            if (statusOrderSelected?.value ==
                                CHANGE_STATUS_ORDER.ACCEPTED)
                              _formUpdateStatus(size),
                            Container(
                              width: size.width,
                              margin: const EdgeInsets.symmetric(vertical: 10),
                              child: AppButton(
                                isLoading: isLoading || orderLoading,
                                onPressed: () async {
                                  if (statusOrderSelected == null) {
                                    scaffoldMessenger(context,
                                        "Veuillez choisir le statut de la commande",
                                        color: Colors.red);
                                    return;
                                  }

                                  if (statusOrderSelected!.value ==
                                          CHANGE_STATUS_ORDER.ACCEPTED &&
                                      deliveryFeeController.text.isEmpty) {
                                    scaffoldMessenger(context,
                                        "Le montant de livraison est obligatoire",
                                        color: Colors.red);
                                    return;
                                  }

                                  if (statusOrderSelected!.value ==
                                          CHANGE_STATUS_ORDER.CANCEL &&
                                      reasonController.text.isEmpty) {
                                    scaffoldMessenger(
                                        context, "La raison est obligatoire",
                                        color: Colors.red);
                                    return;
                                  }
                                  BlocProvider.of<OrderBloc>(context).add(
                                    ChangerStatusOrderEvent(
                                      data: UpdateStatusOrderParams(
                                        orderId: widget.order.id!,
                                        status: statusOrderSelected!.value.name,
                                        deliveryDate: DateFormat('yyyy-MM-dd')
                                            .format(selectedDate),
                                        deliveryFee:
                                            deliveryFeeController.text.isEmpty
                                                ? null
                                                : (int.tryParse(
                                                        deliveryFeeController
                                                            .text) ??
                                                    0),
                                        reason: reasonController.text.isEmpty
                                            ? null
                                            : reasonController.text,
                                      ),
                                    ),
                                  );
                                },
                                label: "Changer le statut",
                              ),
                            ),
                          ],
                        ),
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

  Column _formCancelOrder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 10, top: SIZE),
          child: Text(
            "Raison du refus",
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.labelMedium!,
          ),
        ),
        TextFormField(
          keyboardType: TextInputType.multiline,
          maxLength: 50,
          maxLines: 4,
          controller: reasonController,
        ),
      ],
    );
  }

  Column _formUpdateStatus(Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: size.width,
          margin: EdgeInsets.only(top: SIZE),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ...amountDeliveryFeeDisplay.map(
                  (e) => Container(
                    margin: const EdgeInsets.only(right: 10),
                    child: ActionChip(
                      backgroundColor:
                          e == deliveryFeeSelected ? primaryColor : null,
                      labelStyle: TextStyle(
                          color:
                              e == deliveryFeeSelected ? Colors.white : null),
                      side: BorderSide(
                          color: e == deliveryFeeSelected
                              ? Colors.white
                              : const Color(0xFF000000)),
                      padding: const EdgeInsets.symmetric(
                        vertical: 5,
                        horizontal: 10,
                      ),
                      label: Text(e.toString().formatCurrency()),
                      onPressed: () {
                        setState(() {
                          deliveryFeeController.text = e.toString();
                          deliveryFeeSelected = e;
                        });
                      },
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 10, top: SIZE),
          child: Text(
            "Montant de la livraison",
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.labelMedium!,
          ),
        ),
        TextFormField(
          controller: deliveryFeeController,
          keyboardType: TextInputType.number,
        ),
        GestureDetector(
          onTap: () async {
            DateTime? date = await Modals.showBottomModalSelectDate(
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 10, top: SIZE),
                child: Text(
                  "Date de la livraison",
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.labelMedium!,
                ),
              ),
              AbsorbPointer(
                absorbing: true,
                child: TextFormField(
                  controller: TextEditingController(
                      text: DateFormat('dd LLLL yyyy', 'fr')
                          .format(selectedDate)),
                  keyboardType: TextInputType.none,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

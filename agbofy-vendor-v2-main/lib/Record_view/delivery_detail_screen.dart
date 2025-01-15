import 'package:agbofy_merchant_app/core/models/DeliveryMan.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/delivery_man_bloc.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/shared/empty_widget.dart';
import '../core/constants.dart';
import '../core/utils.dart';

class DeliveryDetailScreen extends StatefulWidget {
  final String deliveryId;

  const DeliveryDetailScreen({super.key, required this.deliveryId});

  @override
  State<DeliveryDetailScreen> createState() => _DeliveryDetailScreenState();
}

class _DeliveryDetailScreenState extends State<DeliveryDetailScreen> {
  bool isLoading = false;

  DeliveryMan? data;

  @override
  void initState() {
    fetchOneData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return BlocListener<DeliveryManBloc, DeliveryManState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is DeliveryManLoading;
        });
        if (state is OneDeliveryManLoaded) {
          data = state.data;
          setState(() {});
        }

        if (state is DeliveryManDeleted) {
          scaffoldMessenger(context, state.message, color: Colors.green);
          Navigator.pop(context);
        }

        if (state is DeliveryManError) {
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
      },
      child: RefreshIndicator(
        onRefresh: () async {
          fetchOneData();
        },
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                if (isLoading)
                  const LinearProgressIndicator(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                if (data == null || isLoading)
                  Center(
                    child: EmptyWidget(
                      emptyText: "Aucun livreur trouvé",
                      loading: isLoading,
                    ),
                  ),
                if (!isLoading && data != null) ...[
                  Container(
                    padding: const EdgeInsets.all(6),
                    margin:
                        EdgeInsets.symmetric(vertical: SIZE, horizontal: SIZE),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                        color: Colors.white),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(
                                Icons.arrow_back,
                                size: 30.0,
                              ),
                            ),
                          ),
                        ),
                        /*IconButton.outlined(
                          onPressed: () {
                            Navigator.pushNamed(
                                context, RouterGenerator.deliveryUpdate,
                                arguments: data!.id!);
                          },
                          icon: const Icon(Icons.edit),
                        ),*/
                        // const SizedBox(width: 10),
                        IconButton(
                          color: Colors.white,
                          style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all(Colors.red),
                          ),
                          icon: const Icon(
                            Icons.delete_forever,
                          ),
                          onPressed: () {
                            scaffoldMessenger(
                              context,
                              "Voulez-vous vraiment supprimer le livreur?",
                              color: Colors.red,
                              labelAction: "Oui",
                              onPressedAction: () {
                                BlocProvider.of<DeliveryManBloc>(context).add(
                                    SubmitDeletedDeliveryManEvent(
                                        id: this.widget.deliveryId));
                              },
                            );
                          },
                        )
                      ],
                    ),
                  ),
                  SpGrid(
                    spacing: SIZE,
                    runSpacing: SIZE,
                    children: [
                      SpGridItem(
                        lg: 6,
                        md: 6,
                        child: Container(
                          decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(14))),
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: SpGrid(
                            spacing: SIZE,
                            runSpacing: 10,
                            children: [
                              SpGridItem(
                                  child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Container(
                                      width: 100,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 20),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(20),
                                        ),
                                        color: blackColor,
                                      ),
                                      child: Text(
                                        "${(data?.isActive ?? false) ? 'Actif' : 'Inactif'}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium!
                                            .copyWith(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                  DottedBorder(
                                    dashPattern: [8, 8],
                                    color: primaryColor,
                                    strokeWidth: 1.0,
                                    borderType: BorderType.Circle,
                                    child: Padding(
                                      padding: const EdgeInsets.all(1.0),
                                      child: CircleAvatar(
                                        radius: 55,
                                        backgroundImage:
                                            data?.networkImage.image,
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                              SpGridItem(
                                child: Container(
                                  // margin: const EdgeInsets.symmetric(vertical: 4),
                                  alignment: Alignment.centerLeft,
                                  // height: 40,
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(14),
                                      ),
                                      color: primaryColor),
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Contact du livreur",
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium!
                                            .copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                      ),
                                      Text("${data?.phone ?? ""}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium!
                                              .copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.white)),
                                    ],
                                  ),
                                ),
                              ),
                              SpGridItem(
                                child: Container(
                                  alignment: Alignment.centerLeft,
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black12),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(14),
                                      ),
                                      color: secondaryColor),
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Nom du livreur",
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium!
                                            .copyWith(
                                                fontWeight: FontWeight.bold),
                                      ),
                                      Text("${data?.firstName ?? ""}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium!
                                              .copyWith(
                                                  fontWeight: FontWeight.w400)),
                                    ],
                                  ),
                                ),
                              ),
                              SpGridItem(
                                child: Container(
                                  alignment: Alignment.centerLeft,
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black12),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(14),
                                      ),
                                      color: secondaryColor),
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Prenoms du livreur",
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium!
                                            .copyWith(
                                                fontWeight: FontWeight.bold),
                                      ),
                                      Text("${data?.lastName ?? ""}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium!
                                              .copyWith(
                                                  fontWeight: FontWeight.w400)),
                                    ],
                                  ),
                                ),
                              ),
                              if (data?.email != null)
                                SpGridItem(
                                  child: Container(
                                    alignment: Alignment.centerLeft,
                                    decoration: BoxDecoration(
                                        border:
                                            Border.all(color: Colors.black12),
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(14),
                                        ),
                                        color: secondaryColor),
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "E-mail",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium!
                                              .copyWith(
                                                  fontWeight: FontWeight.bold),
                                        ),
                                        Text("${data?.email ?? ""}",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium!
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.w400)),
                                      ],
                                    ),
                                  ),
                                )
                            ],
                          ),
                        ),
                      ),
                      SpGridItem(
                        lg: 6,
                        md: 6,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(14))),
                          child: SpGrid(
                            spacing: 20,
                            runSpacing: 10,
                            children: [
                              SpGridItem(
                                xs: 6,
                                order:
                                    const SpOrder(sm: 0, xs: 0, lg: 0, md: 0),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 6, horizontal: 8),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.black12),
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(10),
                                    ),
                                    color: secondaryColor,
                                  ),
                                  child: SpGrid(
                                    crossAlignment: WrapCrossAlignment.center,
                                    children: [
                                      SpGridItem(
                                        // lg: 3,
                                        // md: 3,
                                        sm: 12,
                                        xs: 12,
                                        order: const SpOrder(
                                            sm: 0, xs: 0, lg: 0, md: 0),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 20, horizontal: 20),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                const BorderRadius.all(
                                              Radius.circular(10),
                                            ),
                                            color: primaryColor,
                                          ),
                                          child: Text(
                                            "0",
                                            style: TextStyle(
                                                fontSize: 30,
                                                fontWeight: FontWeight.bold,
                                                foreground: Paint()
                                                  ..style = PaintingStyle.fill
                                                  ..strokeWidth = 2
                                                  ..color = Colors.white),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      SpGridItem(
                                        // lg: 9,
                                        // md: 9,
                                        xs: 12,
                                        sm: 12,
                                        order: const SpOrder(
                                            sm: 1, xs: 1, lg: 0, md: 0),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5, horizontal: 20),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(20),
                                            ),
                                          ),
                                          child: const Text(
                                            "Livraisons effectuées",
                                            style: TextStyle(
                                                fontWeight: FontWeight.w500),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SpGridItem(
                                xs: 6,
                                order:
                                    const SpOrder(sm: 0, xs: 0, lg: 0, md: 0),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 6, horizontal: 8),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.black12),
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(10),
                                    ),
                                    color: secondaryColor,
                                  ),
                                  child: SpGrid(
                                    crossAlignment: WrapCrossAlignment.center,
                                    children: [
                                      SpGridItem(
                                        // lg: 3,
                                        // md: 3,
                                        sm: 12,
                                        xs: 12,
                                        order: const SpOrder(
                                            sm: 0, xs: 0, lg: 0, md: 0),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 20, horizontal: 20),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(10),
                                            ),
                                            color: Color.fromARGB(
                                                255, 255, 124, 65),
                                          ),
                                          child: Text(
                                            "0",
                                            style: TextStyle(
                                                fontSize: 30,
                                                fontWeight: FontWeight.bold,
                                                foreground: Paint()
                                                  ..style = PaintingStyle.fill
                                                  ..strokeWidth = 2
                                                  ..color = Colors.white),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      SpGridItem(
                                        xs: 12,
                                        sm: 12,
                                        order: const SpOrder(
                                            sm: 1, xs: 1, lg: 0, md: 0),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5, horizontal: 20),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(20),
                                            ),
                                          ),
                                          child: const Text(
                                            "Livraisons en attente",
                                            style: TextStyle(
                                                fontWeight: FontWeight.w500),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SpGridItem(
                                child: SpGrid(
                                  runSpacing: 10,
                                  children: List.generate(
                                    2,
                                    (index) => SpGridItem(
                                      child: Container(
                                        decoration: BoxDecoration(
                                            color: secondaryColor,
                                            border: Border.all(
                                                color: Colors.black12),
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(10))),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Container(
                                                decoration: const BoxDecoration(
                                                    border: Border(
                                                        bottom: BorderSide(
                                                            color: Colors
                                                                .black12))),
                                                alignment: Alignment.center,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 8),
                                                child: const Text(
                                                  "Livraisons effectués",
                                                  textAlign: TextAlign.center,
                                                )),
                                            Container(
                                              constraints: BoxConstraints(
                                                  minHeight: height / 7),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void fetchOneData() {
    BlocProvider.of<DeliveryManBloc>(context)
        .add(FetchOneDeliveryManEvent(id: widget.deliveryId));
  }
}

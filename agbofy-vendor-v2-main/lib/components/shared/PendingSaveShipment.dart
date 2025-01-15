import 'package:flutter/material.dart'
    show Align, Alignment, AnnotatedRegion, BorderRadius, Brightness, BuildContext, Card, Color, Colors, Column, Container, CrossAxisAlignment, EdgeInsets, Expanded, FontWeight, Icon, Icons, InkWell, LinearProgressIndicator, MainAxisAlignment, MediaQuery, Navigator, Padding, Radius, RoundedRectangleBorder, Row, Scaffold, ShapeDecoration, Size, SizedBox, State, StatefulWidget, Text, TextAlign, TextOverflow, Theme, Visibility, Widget;
import 'package:flutter/services.dart'
    show Color, FontWeight, Size, SystemUiOverlayStyle, TextAlign;

import '../../core/constants.dart';

Color bottomSheetColor = const Color.fromRGBO(45, 43, 78, 1);

class PendingSaveShipment extends StatefulWidget {
  String? label;
  String? message;

  PendingSaveShipment(
      {super.key,
      this.label = "Chargement en cours",
      this.message = "Veuillez patienter..."});

  @override
  State<PendingSaveShipment> createState() => _PendingSaveShipmentState();
}

class _PendingSaveShipmentState extends State<PendingSaveShipment> {
  Color scaffoldColor = const Color.fromRGBO(252, 251, 254, 1);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return AnnotatedRegion(
      value:  const SystemUiOverlayStyle(
          statusBarColor: Colors.white,
          statusBarIconBrightness: Brightness.dark),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
          width: size.width,
          margin: EdgeInsets.only(top: size.height / 1.35),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${widget.label}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.left,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "${widget.message}",
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.left,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    const LinearProgressIndicator(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

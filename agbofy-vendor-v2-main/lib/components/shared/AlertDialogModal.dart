import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';

import 'AppButton.dart';


Color bottomSheetColor = const Color.fromRGBO(45, 43, 78, 1);

class Action {
  final String title;
  final String message;
  String? actionLabelAccept;
  final String? actionLabelDeny;
  final String path;
  final String action;
  final dynamic paramsRoute;

  Action({required this.title,
    required this.message,
    this.actionLabelAccept,
    this.actionLabelDeny,
    this.paramsRoute,
    required this.path,
    required this.action});
}

class AlertDialogModal extends StatefulWidget {
  final dynamic data;

  const AlertDialogModal({Key? key, required this.data}) : super(key: key);

  @override
  State<AlertDialogModal> createState() => _AlertDialogModalState();
}

class _AlertDialogModalState extends State<AlertDialogModal> {
  Color scaffoldColor = const Color.fromRGBO(252, 251, 254, 1);

  Action get action {
    return Action(
      title: "Notification",
      message:
      "cette notification est en rapport avec une de vos commandes",
      actionLabelAccept: "Ok",
      actionLabelDeny: "Ignorer",
      path: "",
      paramsRoute: {},
      action: widget.data["action"],
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery
        .of(context)
        .size;
    const overlayColorModal = Color.fromRGBO(157, 156, 163, .3);
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
          width: size.width,
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.symmetric(horizontal: 20).copyWith(
            bottom: size.height / 12,
            top: size.height / 3.5,
          ),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: ShapeDecoration(
                    color: overlayColorModal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.close,
                      color: bottomSheetColor,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: size.width / 1.5,
                  child: Lottie.asset("assets/animations/notification.zip"),
                ),
              ),
              Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  action.title ?? "",
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: bottomSheetColor,
                    fontWeight: FontWeight.w900,
                    fontSize: size.aspectRatio * 50,
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 25),
                child: Text(
                  action?.message ?? "",
                  textAlign: TextAlign.center,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: bottomSheetColor.withOpacity(.5),
                    fontWeight: FontWeight.w700,
                    fontSize: size.aspectRatio * 30,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Column(
                      children: [
                        AppButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          label: action?.actionLabelDeny ?? "",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AppButton(
                      onPressed: () {
                        Navigator.popAndPushNamed(
                          context,
                          action.path,
                          arguments: action.paramsRoute ?? {},
                        );
                      },
                      label: action?.actionLabelAccept ?? "",
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/constants.dart';
import '../core/repositories/app_repository.dart';
import '../core/router_generator.dart';

class TopBarPrimary extends StatefulWidget {
  final VoidCallback? onPressed;

  const TopBarPrimary({Key? key, this.onPressed}) : super(key: key);

  @override
  State<TopBarPrimary> createState() => _TopBarPrimaryState();
}

class _TopBarPrimaryState extends State<TopBarPrimary> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          alignment: Alignment.center,
          margin: EdgeInsets.symmetric(vertical: 5, horizontal: SIZE),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              isDesktop(context)
                  ? Row(
                      children: [
                        SvgPicture.asset(
                          "assets/images/Calendar.svg",
                          color: primaryColor,
                          width: 20,
                          height: 20,
                        ),
                        const SizedBox(width: 10.0),
                        const Text(
                          "22 Novembre 2023",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  : InkWell(
                      onTap: widget.onPressed,
                      child: Icon(Icons.menu, color: blackColor),
                    ),
              Row(
                children: [
                  IconButton(
                    onPressed: () async {
                      logOut();
                    },
                    icon: SvgPicture.asset(
                      "assets/images/Logout.svg",
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 16.0,
                        child: SvgPicture.asset(
                          "assets/images/Buy2.svg",
                          color: Colors.black,
                          width: 20,
                          height: 20,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: CircleAvatar(
                          radius: 8.0,
                          backgroundColor: primaryColor,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                "assets/images/ArrowLeft.svg",
                                color: Colors.black,
                                width: 5,
                                height: 8,
                              ),
                              SvgPicture.asset(
                                "assets/images/ArrowRight.svg",
                                color: Colors.black,
                                width: 5,
                                height: 8,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.only(left: 10),
                    margin: const EdgeInsets.only(left: 10),
                    decoration: const BoxDecoration(
                        border:
                            Border(left: BorderSide(color: Colors.black26))),
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 20.0,
                          backgroundColor: Colors.blue,
                          child: Image.asset(
                            "assets/images/brainstorm.png",
                            width: 30,
                            height: 30,
                          ),
                        ),
                        const Positioned(
                          right: 0,
                          top: 0,
                          child: CircleAvatar(
                            radius: 6.0,
                            backgroundColor: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> logOut() async {
    AppRepository().persistToken(null);
    Navigator.pushNamedAndRemoveUntil(
        context, RouterGenerator.loginRoute, (Route<dynamic> route) => false);
  }
}

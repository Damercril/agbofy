import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../core/constants.dart';

class DetailOrderFirstPart extends StatelessWidget {
  const DetailOrderFirstPart({
    super.key,
    required this.height,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              const CircleAvatar(
                radius: 8.0,
                backgroundColor: Color.fromARGB(255, 255, 124, 65),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                width: 2,
                height: height / 10,
                color: primaryColor,
              ),
              const CircleAvatar(
                radius: 8.0,
                backgroundColor: Color.fromARGB(255, 255, 124, 65),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                width: 2,
                height: height / 10,
                color: primaryColor,
              ),
              const CircleAvatar(
                radius: 8.0,
                backgroundColor: Color.fromARGB(255, 255, 124, 65),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                width: 2,
                height: height / 10,
                color: primaryColor,
              ),
              const CircleAvatar(
                radius: 8.0,
                backgroundColor: Color.fromARGB(255, 255, 124, 65),
              ),
            ],
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: SvgPicture.asset(
                        "assets/images/Paper.svg",
                        width: 30,
                        height: 30,
                        color: Colors.black87,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "CREATION",
                            style: Theme.of(context).textTheme.labelSmall!,
                          ),
                          Text(
                            "Création de la commande",
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(fontSize: 10),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: height / 12,
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: SvgPicture.asset(
                        "assets/images/ShieldDone.svg",
                        width: 30,
                        height: 30,
                        color: Colors.black87,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ACCEPTE",
                            style: Theme.of(context).textTheme.labelSmall!,
                          ),
                          Text(
                            "Accepté par user @agbofy.com",
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(fontSize: 10),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: height / 12,
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: SvgPicture.asset(
                        "assets/images/PaperUpload.svg",
                        width: 30,
                        height: 30,
                        color: Colors.black87,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "PREPARED",
                            style: Theme.of(context).textTheme.labelSmall!,
                          ),
                          Text(
                            "Preparée par user @agbofy.com",
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(fontSize: 10),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: height / 12,
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: SvgPicture.asset(
                        "assets/images/Profile.svg",
                        width: 30,
                        height: 30,
                        color: Colors.black87,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ASSIGNE",
                            style: Theme.of(context).textTheme.labelSmall!,
                          ),
                          Text(
                            "Assignée par user @agbofy.com a livreur traoré",
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(fontSize: 10),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

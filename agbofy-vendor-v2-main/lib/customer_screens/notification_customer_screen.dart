import 'package:flutter/material.dart';

import '../core/constants.dart';

class NotificationCustomerScreen extends StatefulWidget {
  const NotificationCustomerScreen({super.key});

  @override
  State<NotificationCustomerScreen> createState() => _NotificationCustomerScreenState();
}

class _NotificationCustomerScreenState extends State<NotificationCustomerScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding:  EdgeInsets.all(SIZE),
      child: Column(
        children: [
          NotificationWidget(
            isOpen: false,
            title: 'Événements Spéciaux',
            duration: 5,
          ),
          NotificationWidget(
            isOpen: true,
            title: 'Promotions et Offres Spéciales',
            duration: 10,
          ),
          NotificationWidget(
            isOpen: true,
            title: 'Actualités et Mises à Jour',
            duration: 12,
          ),
          NotificationWidget(
            isOpen: true,
            title: 'Rappels de Panier Abandonné',
            duration: 12,
          ),
        ],
      ),
    );
  }
}

class NotificationWidget extends StatelessWidget {
  NotificationWidget(
      {super.key,
      required this.isOpen,
      required this.title,
      required this.duration});

  String title;
  int duration;
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(vertical: SIZE,horizontal: SIZE*.5),
      decoration: const BoxDecoration(
        color: Colors.white,
          border: Border(bottom: BorderSide(color: Colors.black12))),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isOpen
                ? Colors.grey.withOpacity(.8)
                : primaryColor.withOpacity(.8),
            child: const Icon(
              Icons.notifications,
              color: Colors.white,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isOpen ? "${title}" : "Nouveau Message",
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: isOpen ? const Color(0xFF1D1E23) : primaryColor),
              ),
              Text(
                "il y'a ${duration} minutes",
                style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Colors.grey),
              ),
            ],
          ),
          const Spacer(),
           Icon(
            Icons.arrow_forward_ios_outlined,
            color: Colors.grey.withOpacity(.8),
          )
        ],
      ),
    );
  }
}

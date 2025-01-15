import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../core/router_generator.dart';

class AccountSettingScreen extends StatefulWidget {
  const AccountSettingScreen({super.key});

  @override
  State<AccountSettingScreen> createState() => _AccountSettingScreenState();
}

class _AccountSettingScreenState extends State<AccountSettingScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(SIZE * .5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:  EdgeInsets.symmetric(vertical:SIZE,horizontal: SIZE*0.5),
            child: const Text(
              "Parametre et Confidentialité du compte",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 20,
                color: Color(0xFF1D1E23),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ItemWidget(
            onPressed:(){
              Navigator.pushNamed(
                                context, RouterGenerator.detailsShopCustomer);
            },
            title: 'Information du compte',
            icon: Icons.person_outline, color: Colors.blue,
          ),
          ItemWidget(
            title: 'Notifications',
            icon: Icons.notifications_outlined, color: Colors.amber,
            onPressed:(){
              Navigator.pushNamed(
                                context, RouterGenerator.notificationCustomer);
            },
          ),
          ItemWidget(
            title: 'Confidentialité',
            icon: Icons.lock_outlined, color: Colors.green,
              onPressed:(){
              Navigator.pushNamed(
                                context, RouterGenerator.confidentialityCustomer);
            },
          ),
          ItemWidget(
            title: 'Suprimer le compte',
            icon: Icons.warning_amber, color: Colors.grey,
            onPressed:(){
              Navigator.pushNamed(
                                context, RouterGenerator.accountDeleteCustomer);
            },
          ),
        ],
      ),
    );
  }
}

class ItemWidget extends StatelessWidget {
  ItemWidget({super.key, required this.title, required this.icon, required this.color,this.onPressed});

  String title;
  IconData icon;
  Color color;
  VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: SIZE, horizontal: SIZE * .5),
        decoration: const BoxDecoration(
            color: Colors.white,),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color,
              child: Icon(
                icon,
                color: Colors.white,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              "${title}",
              style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color(0xFF1D1E23)),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios_outlined,
              color: Colors.grey.withOpacity(.8),
            )
          ],
        ),
      ),
    );
  }
}

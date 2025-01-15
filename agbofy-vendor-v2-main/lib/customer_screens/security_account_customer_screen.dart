import 'package:flutter/material.dart';

import '../core/constants.dart';

class SecurityAccountCustomerScreen extends StatefulWidget {
  const SecurityAccountCustomerScreen({super.key});

  @override
  State<SecurityAccountCustomerScreen> createState() =>
      _SecurityAccountCustomerScreenState();
}

class _SecurityAccountCustomerScreenState
    extends State<SecurityAccountCustomerScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: MediaQuery.of(context).size.width,
        margin: EdgeInsets.symmetric(horizontal: SIZE),
        child: Column(
          children: [
            Text('TODO'),
          ],
        ),
      ),
    );
  }
}

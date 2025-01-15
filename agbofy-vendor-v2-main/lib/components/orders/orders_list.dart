import 'package:agbofy_merchant_app/components/items/OrderICardtem.dart';
import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../../core/models/Order.dart';
import '../../core/router_generator.dart';

class OrdersList extends StatelessWidget {
  const OrdersList({super.key, required this.data});

  final List<Order> data;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Container(
      margin: EdgeInsets.only(top: SIZE / 10, bottom: SIZE / 10),
      child: Column(
        children: [
          ...List.generate(
            data.length,
            (index) => OrderICardtem(
              item: data[index],
              onPressed: (id) {
                Navigator.of(context)
                    .pushNamed(RouterGenerator.ordersdetail, arguments: id);
              },
            ),
          ),
        ],
      ),
    );
  }
}

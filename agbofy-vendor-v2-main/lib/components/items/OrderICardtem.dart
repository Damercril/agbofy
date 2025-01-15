import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../../core/models/Order.dart';
import '../shared/CustomPainters.dart';

class OrderICardtem extends StatelessWidget {
  final Function(String id) onPressed;
  final Order item;

  const OrderICardtem({super.key, required this.item, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        this.onPressed(this.item.id!);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10.0, left: 10, right: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: boxShadowSM,
          borderRadius: const BorderRadius.all(
            Radius.circular(14),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (item.client != null &&
                (item.client?.lastName != null ||
                    item.client?.firstName != null)) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                      radius: 13,
                      backgroundColor: primaryColor,
                      child: const Icon(Icons.person,
                          size: 15, color: Colors.white)),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text('${item.client?.fullName}',
                        maxLines:1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith()),
                  )
                ],
              ),
              const SizedBox(height: 5),
              DividerCustom(size)
            ],
            _buildRowItem(
              context,
              label: "Contact du client ",
              iconData: Icons.phone,
              value: item.client?.phone ?? "-",
            ),
            const SizedBox(height: 5),
            DividerCustom(size),
            _buildRowItem(
              context,
              label: "Adresse du client",
              iconData: Icons.place,
              value: item.address?.lang ?? "-",
            ),
            const SizedBox(height: 5),
            DividerCustom(size),
            _buildRowItem(
              context,
              label: "Commande du ",
              iconData: Icons.calendar_month,
              value: item.createdAtFormat ?? "-",
            ),
            if (item.deliveryMan != null) ...[
              const SizedBox(height: 5),
              DividerCustom(size),
              _buildRowItem(
                context,
                label: "Livreur ",
                iconData: Icons.delivery_dining,
                value: item.deliveryMan?.fullName ?? '-',
              ),
              const SizedBox(height: 5),
              DividerCustom(size),
              _buildRowItem(
                context,
                label: "Contact du livreur ",
                iconData: Icons.engineering,
                value: item.deliveryMan?.phone ?? "-",
              ),
            ],
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: item.statusOrderColor.shade50,
                        borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      item.statusOrderName,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: item.statusOrderColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(left: 10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: boxShadowSM,
                      borderRadius: BorderRadius.circular(10)),
                  child: Icon(
                    Icons.arrow_right_alt_outlined,
                    color: primaryColor,
                    size: 18,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Row _buildRowItem(
    BuildContext context, {
    required IconData iconData,
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(iconData, size: 18, color: Colors.black26),
        const SizedBox(width: 5),
        Expanded(
          flex: 2,
          child: Text(
            "$label :",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context)
                .textTheme
                .labelSmall!
                .copyWith(color: Colors.black38),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium!.copyWith()),
        )
      ],
    );
  }

  Container DividerCustom(Size size) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: SizedBox(
        width: size.width,
        height: 1,
        child: CustomPaint(
          painter: DashHorizontalPainter(
            thickness: 1,
            indent: 4,
            color: Colors.black12,
          ),
        ),
      ),
    );
  }
}

import 'package:agbofy_merchant_app/core/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

class OrderDetailTopBar extends StatelessWidget {
  const OrderDetailTopBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(vertical: 10),
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(20),
        ),
        color: Colors.white,
      ),
      child: SpGrid(
        crossAlignment: WrapCrossAlignment.center,
        runSpacing: 10,
        spacing: 10,
        width: MediaQuery.of(context).size.width,
        alignment: WrapAlignment.spaceBetween,
        children: [
          SpGridItem(
            xs: 12,
            sm: 2,
            md: 1,
            lg: 1,
            aligment: Alignment.centerLeft,
            order: const SpOrder(sm: 0, xs: 0, lg: 0, md: 0),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(
                Icons.arrow_back,
                size: 30.0,
              ),
            ),
          ),
          SpGridItem(
            xs: 12,
            sm: 10,
            md: 10,
            aligment: Alignment.centerRight,
            order: const SpOrder(sm: 0, xs: 0, lg: 0, md: 0),
            child: Row(
              mainAxisAlignment: dimensionIsMobile(context)
                  ? MainAxisAlignment.spaceBetween
                  : MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              // runSpacing: 10,
              // spacing: 10,
              children: [
                Visibility(
                  visible:
                      dimensionIsMobile(context) || dimensionIsTablet(context),
                  child: Expanded(
                    flex: dimensionIsMobile(context) ? 2 : 1,
                    child: _buildDropdown(context),
                  ),
                  replacement: _buildDropdown(context),
                ),
                Flexible(
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.black87),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(20),
                        ),
                        color: Colors.white),
                    child: Text(
                      "Pickup",
                      style: Theme.of(context).textTheme.labelSmall!,
                    ),
                  ),
                ),
                Flexible(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                        color: Color.fromARGB(255, 255, 124, 65)),
                    child: Text(
                      "Annuler",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Container _buildDropdown(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      margin: const EdgeInsets.only(right: 10),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(20),
        ),
        color: Color.fromARGB(255, 253, 240, 234),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Livreur traoré",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelMedium!.copyWith(),
          ),
          Flexible(
              child: const Icon(Icons.keyboard_arrow_down,
                  color: Colors.black87, size: 25)),
        ],
      ),
    );
  }
}

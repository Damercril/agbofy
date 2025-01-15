import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../core/constants.dart';
import 'items/icon_button_item.dart';

class TopBarSecondary extends StatefulWidget {
  final VoidCallback onListPressed;
  final VoidCallback onAppsPressed;
  final Widget? titleWidget;
  final VoidCallback? onTap;

  const TopBarSecondary({
    super.key,
    required this.onListPressed,
    required this.onAppsPressed,
    this.titleWidget,
    this.onTap,
  });

  @override
  State<TopBarSecondary> createState() => _TopBarSecondaryState();
}

class _TopBarSecondaryState extends State<TopBarSecondary> {
  int selectedIndex = 0;
  int selectedButtonIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
      ),
      child: SpGrid(
        crossAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.spaceBetween,

        children: [
          SpGridItem(
            xs: 1, // mobile
            sm: 1, // tablet
            md: 1, // desktop
            lg: 1,
            order: const SpOrder(xs: 0, sm: 0, md: 0, lg: 0, xl: 0),
            aligment: Alignment.centerLeft,
            child: InkWell(
              onTap: widget.onTap,
              child: CircleAvatar(
                backgroundColor: primaryColor,
                radius: 18,
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ),
          SpGridItem(
            xs: 10,
            sm: 10,
            md: 5,
            order: const SpOrder(xs: 0, sm: 0, md: 0, lg: 0),
            child: Row(
              children: [
                widget.titleWidget ?? const SizedBox(),
              ],
            ),
          ),
          SpGridItem(
            xs: 12,
            sm: 10,
            md: 4,
            order: const SpOrder(xs: 1, sm: 1, md: 0, lg: 0),
            child: TextFormField(
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: 'Search here...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 5.0)
                    .copyWith(left: 20),
                suffixIcon: const Icon(Icons.search, size: 20),
              ),
            ),
          ),

          SpGridItem(
            xs: 0,
            sm: 4,
            md: 1,
            order: const SpOrder(xs: 1, sm: 1, md: 0, lg: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButtonItem(
                  icon: 'Filter.svg',
                  color: selectedButtonIndex == 0 ? primaryColor : null,
                  onTap: () {
                    setState(() {
                      selectedButtonIndex = 0;
                    });
                    widget.onListPressed();
                  },
                  iconcolor:
                      selectedButtonIndex == 0 ? Colors.white : Colors.black,
                ),
                IconButtonItem(
                  icon: 'category.svg',
                  color: selectedButtonIndex == 1 ? primaryColor : null,
                  onTap: () {
                    setState(() {
                      selectedButtonIndex = 1;
                    });
                    widget.onAppsPressed();
                  },
                  iconcolor:
                      selectedButtonIndex == 1 ? Colors.white : Colors.black,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

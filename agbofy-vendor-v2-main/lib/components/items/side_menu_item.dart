import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants.dart';

class SideMenuItem extends StatelessWidget {
  final int selectedIndex;
  final int index;
  final VoidCallback press;
  final List<Map<String, dynamic>> data;

  const SideMenuItem({
    super.key,
    required this.selectedIndex,
    required this.index,
    required this.data,
    required this.press,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: selectedIndex == index ? primaryColor : Colors.transparent,
      ),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: -4),
        dense: true,
        onTap: press,
        leading: SvgPicture.asset(
          "assets/images/${data[index]['icon']}",
          color: selectedIndex == index ? Colors.white : blackColor,
          width: 20,
          height: 20,
        ),
        title: Text(
          data[index]['title'],
          style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: selectedIndex == index ? Colors.white : blackColor,
              ),
        ),
      ),
    );
  }
}

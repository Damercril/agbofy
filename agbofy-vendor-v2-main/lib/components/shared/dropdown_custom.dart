import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants.dart';

class DropdownCustom extends StatelessWidget {
  final String? hint;
  final List<DropdownMenuItem> items;
  final Function(Object?) onChanged;
  final dynamic valueSelected;
  final bool isLoading;
  final Color? backgroundColorDropdown;

  const DropdownCustom({
    Key? key,
    this.hint,
    this.isLoading = false,
    this.backgroundColorDropdown,
    required this.items,
    required this.onChanged,
    required this.valueSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.only(left: 10),
      constraints: const BoxConstraints(maxHeight: 50, minHeight: 48),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: backgroundColorDropdown ?? secondaryColor,
        border: Border.all(color: Colors.black12, width: 1),
      ),
      child: DropdownButton(
        underline: const SizedBox(),
        dropdownColor: secondaryColor,
        hint: Text(
          hint ?? "",
          style: Theme.of(context).inputDecorationTheme.hintStyle,
        ),
        icon: Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: isLoading
              ? const Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 15,
                      height: 15,
                      child: CircularProgressIndicator(),
                    )
                  ],
                )
              : Icon(
                  CupertinoIcons.chevron_down,
                  color: blackColor,
                  size: 16,
                ),
        ),
        isExpanded: true,
        borderRadius: BorderRadius.circular(8),
        onChanged: (value) {
          // valueSelected = value;
          onChanged(value);
        },
        value: valueSelected,
        items: items.toList(),
      ),
    );
  }
}

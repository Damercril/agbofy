import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../core/constants.dart';
import '../items/icon_button_item.dart';

class HeaderPageWidget extends StatefulWidget {
  final VoidCallback onDisplayList;
  final VoidCallback onDisplayGrid;
    VoidCallback? onMapPressed;
    bool showDisplayMode;
    bool showSearch;
  final Function(String? query) onSearch;
  final List<Widget>? children;

    HeaderPageWidget({
    super.key,
    required this.onDisplayList,
    required this.onDisplayGrid,
    required this.onSearch,
      this.onMapPressed,
    this.children,
      this.showSearch = true,
      this.showDisplayMode = true,
  });

  @override
  State<HeaderPageWidget> createState() => _HeaderPageWidgetState();
}

class _HeaderPageWidgetState extends State<HeaderPageWidget> {
  int selectedButtonIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),

      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
      ),
      child: SpGrid(
        crossAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.spaceBetween,
        runSpacing: 10,
        spacing: 10,
        children: [
          SpGridItem(
            xs: 12,
            sm: 7,

            md: 7,
            order: const SpOrder(xs: 0, sm: 0, md: 0, lg: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: widget.children ?? [],

            ),
          ),
          if(widget.showSearch || widget.showDisplayMode || widget.onMapPressed != null)
          SpGridItem(
            xs: 12,
            sm: 5,
            md: 5,
            order: const SpOrder(xs: 1, sm: 1, md: 0, lg: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if(widget.showSearch ?? false)
                Flexible(
                  child: Container(
                    height: 37,

                    child: TextField(
                      textAlignVertical: TextAlignVertical.center,
                      onChanged: widget.onSearch,
                      decoration: InputDecoration(
                        hintText: 'Search here...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 5.0)
                                .copyWith(left: 20),
                        suffixIcon: const Icon(Icons.search, size: 20),
                      ),
                    ),
                  ),
                ),

                if(widget.showDisplayMode ?? false)

               ...[ IconButtonItem(
                 icon: 'Filter.svg',
                 color: selectedButtonIndex == 0 ? primaryColor : null,
                 onTap: () {
                   setState(() {
                     selectedButtonIndex = 0;
                   });
                   widget.onDisplayList();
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
                     widget.onDisplayGrid();
                   },
                   iconcolor:
                   selectedButtonIndex == 1 ? Colors.white : Colors.black,
                 ),],

                if(widget.onMapPressed != null)
                IconButtonItem(
                  icon: 'Location.svg',
                  color: selectedButtonIndex == 2 ? primaryColor : null,
                  onTap: () {
                    setState(() {
                      selectedButtonIndex = 2;
                    });
                    widget.onMapPressed!();
                  },
                  iconcolor:
                  selectedButtonIndex == 2 ? Colors.white : Colors.black,
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}

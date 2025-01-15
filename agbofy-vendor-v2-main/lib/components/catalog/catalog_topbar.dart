// import 'package:flutter/material.dart';
import 'package:agbofy_merchant_app/components/widgets/icon_button_circle.dart';
import 'package:agbofy_merchant_app/core/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../core/constants.dart';
import '../../core/router_generator.dart';
import '../items/icon_button_item.dart';

class CatalogTopBar extends StatefulWidget {
  final VoidCallback onListPressed;
  final VoidCallback onAppsPressed;
   Function(String querry)? onChanged;
  Function(String querry)? onSubmitted;
  VoidCallback? onEditingComplete;

  CatalogTopBar({
    super.key,
     this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    required this.onListPressed,
    required this.onAppsPressed,
  });

  @override
  State<CatalogTopBar> createState() => _CatalogTopBarState();
}

class _CatalogTopBarState extends State<CatalogTopBar> {
  int selectedIndex = 0;
  int selectedButtonIndex = 0;
  bool isSearchVisible = false;
  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
      ),
      child: SpGrid(
        spacing: 0,
        runSpacing: 10,
        crossAlignment: WrapCrossAlignment.center,
        children: [
          if (dimensionIsDesktop(context))
            SpGridItem(
              md: 7,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildAddIconButton(context),
                  const SizedBox(width: 10),
                  Expanded(child: _buildTagList()),
                ],
              ),
            )
          else ...[
            SpGridItem(
              lg: 1,
              md: 1,
              sm: 2,
              xs: 2,
              order: const SpOrder(xs: 0, md: 0, lg: 0, sm: 0),
              aligment: Alignment.centerLeft,
              child: _buildAddIconButton(context),
            ),
            /*SpGridItem(
              lg: 4,
              md: 4,
              sm: 12,
              xs: 12,
              order: const SpOrder(xs: 1, sm: 1, md: 0, lg: 0),
              aligment: Alignment.center,
              child: _buildTagList(),
            ),*/
          ],
          if (dimensionIsDesktop(context))
            SpGridItem(
              md: 5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(child: _buildSearchBar(context)),
                  const SizedBox(width: 10),
                  _buildDisplayMode(),
                ],
              ),
            )
          else ...[
            SpGridItem(
              lg: 5,
              md: 5,
              sm: 6,
              xs: isSearchVisible ? 12 : 6,
              order: const SpOrder(xs: 0, md: 0, lg: 0, sm: 0),
              aligment: Alignment.centerRight,
              child: _buildSearchBar(context),
            ),
            SpGridItem(
              lg: 2,
              md: 2,
              sm: 4,
              xs: 4,
              order: const SpOrder(xs: 0, md: 0, lg: 0, sm: 0),
              aligment: Alignment.centerRight,
              child: _buildDisplayMode(),
            ),
          ],
        ],
      ),
    );
  }

  Visibility _buildDisplayMode() {
    return Visibility(
      visible: !isSearchVisible,
      child: Container(
        // width: MediaQuery.of(context).size.width.w / 15,
        width: 80,
        // margin: const EdgeInsets.only(left: 10),
        decoration: const BoxDecoration(
          border: Border(
            left: BorderSide(color: Colors.black26),
          ),
        ),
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
              iconcolor: selectedButtonIndex == 0 ? Colors.white : Colors.black,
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
              iconcolor: selectedButtonIndex == 1 ? Colors.white : Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  Visibility _buildSearchBar(BuildContext context) {
    return Visibility(
      visible: !dimensionIsMobile(context),
      replacement: Visibility(
        visible: dimensionIsMobile(context),
        child: Column(
          children: [
            Visibility(
              visible: !isSearchVisible,
              child: IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {
                  setState(() {
                    isSearchVisible = true;
                  });
                },
              ),
            ),
            Visibility(
              visible: isSearchVisible,
              child: SizedBox(
                height: 50,
                width: MediaQuery.of(context).size.width,
                // margin: EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchController,
                  onChanged: widget.onChanged,
                  onSubmitted: (value) {
                    if (widget.onSubmitted != null) widget.onSubmitted!(value);
                  },
                  onEditingComplete: () {
                    if (widget.onSubmitted != null) {
                      widget.onSubmitted!(_searchController.text);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: 'Search here...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    contentPadding: const EdgeInsets.all(8.0),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        setState(() {
                          isSearchVisible = false;
                        });
                      },
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      child: Container(
        alignment: Alignment.center,
        height: 37,
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search here...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 8.0),
            suffixIcon: const Icon(
              Icons.search,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }

  Container _buildTagList() {
    return Container(
      constraints: const BoxConstraints(maxHeight: 10 * 3),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: titleListProduct.length,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              alignment: Alignment.center,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
              decoration: BoxDecoration(
                color:
                    selectedIndex == index ? primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(14.0),
                border: Border.all(
                  color: selectedIndex == index
                      ? Colors.transparent
                      : Colors.black54,
                ),
              ),
              child: Text(titleListProduct[index],
                  style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: selectedIndex == index
                            ? Colors.white
                            : Colors.black54,
                      )

                  // ),
                  ),
            ),
          );
        },
      ),
    );
  }

  Visibility _buildAddIconButton(BuildContext context) {
    return Visibility(
      visible: !isSearchVisible,
      child: IconButtonCircle(
        onTap: () {
          Navigator.of(context).pushNamed(RouterGenerator.catalogadd);
        },
      ),
    );
  }
}

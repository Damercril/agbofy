import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../../core/constants.dart';
import '../items/icon_button_item.dart';

class DeliveryTopBar extends StatefulWidget {
  final VoidCallback onListPressed;
  final VoidCallback onAppsPressed;
  final VoidCallback? onTap;
  const DeliveryTopBar({
    super.key,
    required this.onListPressed,
    required this.onAppsPressed,
    this.onTap,
  });

  @override
  State<DeliveryTopBar> createState() => _DeliveryTopBarState();
}

class _DeliveryTopBarState extends State<DeliveryTopBar> {
  int selectedIndex = 0;
  int selectedButtonIndex = 0;
  bool isSearchVisible = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(vertical:20,horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 12),
      decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(14),
       color: Colors.white
       ),
      child: SpGrid(
        crossAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
        children: [
         SpGridItem(
             lg: 1,
             md: 1,
             sm: 2,
             xs: 2,
              order: const SpOrder(xs: 0, md: 0, lg: 0, sm: 0),
              aligment: Alignment.centerLeft,
              child: Visibility(
                visible: !isSearchVisible,
                child: InkWell(
                  onTap: widget.onTap,
                  child: Container(
                    margin: const EdgeInsets.all(2),
                          padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(30)),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ),
            ),
            SpGridItem(
              lg: 2,
              md: 2,
              sm:4,
              xs: 4,
              order: const SpOrder(xs: 0, md: 0, lg: 0, sm: 0),
              aligment: Alignment.centerRight,
              child: Visibility(
                visible: !isSearchVisible,
                child: Container(
                  margin: const EdgeInsets.all(6),
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(40)),
                  child: const Text(
                    "Liste Livreurs",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  )
                  ),
              ),
            ),
       
        SpGridItem(
          md: 7,
          lg: 7,
          xs: isSearchVisible?12:2,
          sm:isSearchVisible?12:2,
          order: const SpOrder(xs: 0, md: 0, lg: 0, sm: 0),
          aligment: Alignment.centerRight,
                child: Container(
                child: Column(
                  children: [
                    Visibility(
                      visible: isDesktop(context),
                      child: Container(
                        alignment: Alignment.center,
                        height: SIZE * 2,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search here...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            suffixIcon: const Icon(
                              Icons.search,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Visibility(
                      visible: !isDesktop(context),
                      child: Column(
                      // alignment: Alignment.centerRight,
                      children: [
                        Visibility(
                          visible: !isSearchVisible,
                          child: InkWell(
                            child: Icon(Icons.search),
                            onTap: () {
                              setState(() {
                                isSearchVisible = true;
                              });
                            },
                          ),
                        ),
                        Visibility(
                            visible: isSearchVisible,
                            child: Container(
                              height: 50,
                              width: MediaQuery.of(context).size.width,
                              // margin: EdgeInsets.symmetric(horizontal: 16),
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search here...',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  contentPadding: const EdgeInsets.all(8.0),
                                  suffixIcon: IconButton(
                                    icon: Icon(Icons.close),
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
                  ],
                ),
              ),
        ),
       SpGridItem(
              lg: 2,
              md: 2,
              sm: isSearchVisible?0:4,
              xs: isSearchVisible?0:4,
              order: const SpOrder(xs: 0, md: 0, lg: 0, sm: 0),
              aligment: Alignment.centerRight,
              child: Visibility(
                visible: !isSearchVisible,
                child: Container(
                    // width: MediaQuery.of(context).size.width.w / 15,
                    width: 80,
                    // margin: const EdgeInsets.only(left: 10),
                    decoration:  BoxDecoration(
                        border: Border(left: BorderSide(color:Colors.black26))),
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
                          iconcolor: selectedButtonIndex == 0
                              ? Colors.white
                              : Colors.black,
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
                          iconcolor: selectedButtonIndex == 1
                              ? Colors.white
                              : Colors.black,
                        ),
                      ],
                    )),
              ),
            ),
      ]),
    );
  }
}

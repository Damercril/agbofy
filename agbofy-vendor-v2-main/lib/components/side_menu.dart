import 'package:flutter/material.dart';

import '../core/app_init.dart';
import '../core/constants.dart';
import 'items/side_menu_item.dart';
import 'menu_header.dart';

class SideMenu extends StatefulWidget {
  final double height;
  final USER_TYPE_CONNECTED userType;

  const SideMenu({super.key, required this.height, required this.userType});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  int selectedIndex = 0;
  List<Map<String, dynamic>> menus = [];

  @override
  initState() {
    super.initState();
    String currentRoute = AppInit.hiveSettingBox.get("current_page_route");
    selectedIndex = loadMenu.indexWhere(
      (element) =>
          currentRoute.startsWith(element["path"].toString().split("-").first),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 20),
      decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(right: BorderSide(color: Colors.black12))),
      child: Column(
        children: [
          MenuHeader(),
          Expanded(
            flex: 4,
            child: ListView.builder(
              itemCount: loadMenu.length,
              itemBuilder: (context, index) {
                return SideMenuItem(
                  selectedIndex: selectedIndex,
                  index: index,
                  data: loadMenu,
                  press: () { 
                    if (selectedIndex != index) {
                      Navigator.of(context).pushNamed(loadMenu[index]['path']);
                    }
                  },
                );
              },
            ),
          ),
          Flexible(
            flex: 2,
            child: Container(
              width: MediaQuery.of(context).size.width / 1.9,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(14)),
                color: Colors.indigo.withOpacity(0.1),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 80,
                    height: 40,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage("assets/images/logo_app.png"),
                            fit: BoxFit.cover)),
                  ),
                  const Flexible(
                    child: Text(
                      "Subsrciption",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  const Flexible(
                    child: Text(
                      "Simple",
                      style: TextStyle(
                          color: Color.fromARGB(255, 102, 73, 237),
                          fontWeight: FontWeight.w600,
                          fontSize: 14),
                    ),
                  ),
                  const Flexible(
                    child: Text(
                      "Exopire 30 novembre 2023",
                      style: TextStyle(
                          fontSize: 8,
                          color: Colors.grey,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 14),
                    margin: const EdgeInsets.only(top: 8),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                      color: Color.fromARGB(255, 19, 22, 55),
                    ),
                    child: const Text(
                      "Vos Applications",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  List<Map<String, dynamic>> get loadMenu {
    if (widget.userType == USER_TYPE_CONNECTED.CUSTOMER) {
      return menuItemsCustomer;
    } else {
      return menuItems;
    }
  }
}

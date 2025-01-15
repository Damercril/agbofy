import 'layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../components/side_menu.dart';
import '../components/widgets/title_widget.dart';
import '../core/app_init.dart';
import '../core/constants.dart';
import '../core/models/Shop.dart';
import '../core/router_generator.dart';
import '../core/state_manager/bloc/logout_shop_bloc.dart';
import '../core/utils.dart';

class MainLayout extends Layout {
  String? title;

  MainLayout({super.key, required this.pageScreen, this.title})
      : super(pageScreen: pageScreen);
  final Widget pageScreen;

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  bool isDrawerOpen = false;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutShopBloc, LogoutShopState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is LogoutShopLoading;
        });

        if (state is LogoutShopSuccess) {
          Navigator.pushNamedAndRemoveUntil(
              context,
              RouterGenerator.listeShopCustomer,
              (Route<dynamic> route) => false);
        }

        if (state is LogoutShopError) {
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SafeArea(
            child: Scaffold(
              appBar: AppBar(
                elevation: 10,
                leading: IconButton(
                  onPressed: () {
                    isDrawerOpen = !isDrawerOpen;
                    scaffoldKey.currentState!.openDrawer(); 
                    setState(() {});
                  },
                  icon: Icon(Icons.menu, color: blackColor),
                ),
                title: TitleWidget(title: widget.title ?? "Parametre et Confidentialité"), 
                actions: [
                  IconButton.filledTonal(
                    onPressed: () async {
                      logOut();
                    },
                    icon: const Icon(Icons.logout),
                    iconSize: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ValueListenableBuilder<Box<Shop>>(
                      valueListenable: AppInit.hiveProfileShopBox.listenable(),
                      builder: (context, value, child) {
                        Shop? data = value.get("$storageKey$storageShopSuffix");
                        return IconButton.filledTonal(
                          onPressed: () async {
                            // Navigator.pushNamed(
                            //     context, RouterGenerator.detailsShopCustomer);
                            Navigator.pushNamed(
                                context, RouterGenerator.accountsetting);
                          },
                          icon: Text('${data?.initialName}'),
                          iconSize: 20,
                        );
                      },
                    ),
                  ),
                ],
              ),
              key: scaffoldKey,
              backgroundColor: secondaryColor,
              drawer: !isDesktop(context)
                  ? Drawer(
                      child: SideMenu(
                        userType: USER_TYPE_CONNECTED.SHOP,
                        height: MediaQuery.of(context).size.height,
                      ),
                    )
                  : null,
              body: Row(
                children: [
                  isDesktop(context)
                      ? Expanded(
                          flex: 2,
                          child: SideMenu(
                            userType: USER_TYPE_CONNECTED.SHOP,
                            height: MediaQuery.of(context).size.height,
                          ),
                        )
                      : const SizedBox(),
                  Expanded(
                    flex: isDesktop(context) ? 8 : 10,
                    child: Column(
                      children: [
                        /*TopBarPrimary(
                        onPressed: () {

                        },
                      ),*/
                        Expanded(child: widget.pageScreen),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> logOut() async {
    // AppRepository().persistToken(null);
    BlocProvider.of<LogoutShopBloc>(context).add(SubmitLogoutShopEvent());
  }
}

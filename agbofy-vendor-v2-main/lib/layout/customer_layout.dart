import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../components/side_menu.dart';
import '../components/widgets/title_widget.dart';
import '../core/app_init.dart';
import '../core/constants.dart';
import '../core/models/Profile.dart';
import '../core/models/User.dart';
import '../core/repositories/app_repository.dart';
import '../core/router_generator.dart';
import '../core/state_manager/bloc/profile_user_bloc.dart';
import 'layout.dart';

class CustomerLayout extends Layout {
  final String title;

  const CustomerLayout(
      {required this.title, super.key, required this.pageScreen})
      : super(pageScreen: pageScreen);
  final Widget pageScreen;

  @override
  State<CustomerLayout> createState() => _CustomerLayoutState();
}

class _CustomerLayoutState extends State<CustomerLayout> {
  int selectedIndex = 0;
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  bool isDrawerOpen = false;

  @override
  void initState() {
    BlocProvider.of<ProfileBloc>(context).add(FetchProfileUserShopEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SafeArea(
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: secondaryColor,
            appBar: AppBar(
              leading: IconButton.filledTonal(
                onPressed: () async {
                  logOut();
                },
                icon: const Icon(Icons.logout),
                iconSize: 20,
              ),
              elevation: 10,
              title: TitleWidget(title: widget.title),
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ValueListenableBuilder<Box<Profile>>(
                    valueListenable: AppInit.hiveProfileUserBox.listenable(),
                    builder: (context, value, child) {
                      User? user =
                          value.get("$storageKey$storageUserSuffix")?.user;
                      return IconButton.filledTonal(
                        onPressed: () async {},
                        icon: Text('${user?.initialName}'),
                        iconSize: 20,
                      );
                    },
                  ),
                ),
              ],
            ),
            body: Row(
              children: [
                isDesktop(context)
                    ? Expanded(
                        flex: 2,
                        child: SideMenu(
                          userType: USER_TYPE_CONNECTED.CUSTOMER,
                          height: MediaQuery.of(context).size.height,
                        ),
                      )
                    : const SizedBox(),
                Expanded(
                  flex: isDesktop(context) ? 8 : 10,
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Expanded(child: widget.pageScreen), 
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> logOut() async {
    AppRepository().persistToken(null);
    Navigator.pushNamedAndRemoveUntil(
        context, RouterGenerator.loginRoute, (Route<dynamic> route) => false);
  }
}

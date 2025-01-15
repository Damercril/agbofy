import 'package:flutter/material.dart';
import '../core/constants.dart';

class Layout extends StatefulWidget {
  const Layout({super.key, required this.pageScreen});

  final Widget pageScreen;

  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SafeArea(
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: secondaryColor,
            body: widget.pageScreen,
          ),
        );
      },
    );
  }
}

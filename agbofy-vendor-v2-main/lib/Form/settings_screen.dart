import 'package:agbofy_merchant_app/components/widgets/toggle_action_button.dart';
import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/settings/boutik_state.dart';
import '../components/settings/form_settings_widget.dart'; 
import '../components/settings/page_view_setting.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      child: Container(
        width: MediaQuery.of(context).size.width,
        margin: EdgeInsets.symmetric(horizontal: SIZE),
        child: SpGrid(
          // crossAxisAlignment: CrossAxisAlignment.start,
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          runSpacing: 10,
          spacing: 10,
          children: [
            SpGridItem(
              xs: 12,
              sm: 12,
              md: 12,
              order: const SpOrder( xs: 0, sm: 0),
              child: PageViewSetting(
                height: height,
                width: width,
              ),
            ),

            SpGridItem(
              xs: 12,
              sm: 12,
              md: 8,
              order: const SpOrder(xs: 2, sm: 2, md: 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FormSettingsWidget(height: height, width: width),
                  Align(
                    alignment: Alignment.center,
                    child: ToggleActionButton(
                      onCancel: () {},
                      onValidate: () {},
                    ),
                  ),
                  SizedBox(height: SIZE),
                ],
              ),
            ),
            SpGridItem(
              xs: 12,
              sm: 12,
              md: 4,
              order: const SpOrder(xs: 1, sm: 1, md: 0),
              child: BoutikState(
                height: height,
                width: width,
              ),
            ),
          ], 
        ),
      ),
    );
  }
}

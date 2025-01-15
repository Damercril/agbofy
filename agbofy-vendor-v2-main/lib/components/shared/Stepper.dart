import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../core/constants.dart';

class StepperApp extends StatelessWidget {
  final int lengthItems;
  final int currentStepIndex;

  const StepperApp(
      {super.key, required this.lengthItems, required this.currentStepIndex});

  @override
  Widget build(BuildContext context) {
    return SpGrid(
      spacing: 5,
      alignment: WrapAlignment.spaceEvenly,
      crossAlignment: WrapCrossAlignment.center,
      children: List.generate(
        lengthItems,
            (index) => SpGridItem(
          sm: 12 ~/ lengthItems,
          xs: 12 ~/ lengthItems,
          order: const SpOrder(sm: 0, xs: 0, md: 0, lg: 0),
          child: Container(
            decoration: BoxDecoration(
              color: currentStepIndex >= index
                  ? primaryColor
                  : const Color.fromARGB(255, 210, 207, 205),
              borderRadius: const BorderRadius.all(
                Radius.circular(14),
              ),
            ),
            height: 8,
          ),
        ),
      ),
    );
  }
}

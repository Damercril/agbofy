import 'package:flutter/material.dart';

import '../../core/constants.dart';

class AppButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;
  final String label;

  const AppButton(
      {super.key,
      this.isLoading = false,
      required this.label,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(
          isLoading ? primaryColor.shade100 : primaryColor,
        ),
      ),
      child: Visibility(
        visible: isLoading,
        replacement: Text(
          label,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        child: const SizedBox(
          width: 17,
          height: 17,
          child: CircularProgressIndicator(
            color: Colors.black12,
          ),
        ),
      ),
    );
  }
}

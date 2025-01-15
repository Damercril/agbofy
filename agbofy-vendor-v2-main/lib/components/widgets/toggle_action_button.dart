import 'package:agbofy_merchant_app/core/dimensions.dart';
import 'package:flutter/material.dart';

import '../../core/constants.dart';

class ToggleActionButton extends StatelessWidget {
  final String labelCancel;
  final String labelValidation;
  final VoidCallback onCancel;
  final VoidCallback onValidate;

  final bool loading;

  const ToggleActionButton(
      {super.key,
      this.labelCancel = "Annuler",
      this.labelValidation = "Enregistrer",
      required this.onCancel,
      required this.onValidate,
      this.loading = false});

  @override
  Widget build(BuildContext context) {
    double divisorMin = dimensionIsDesktop(context) ? 4.0 : 2.1;
    double divisorMax = dimensionIsDesktop(context) ? 3.0 : 1.2;
    double _fontSize =
        15; // dimensionIsDesktop(context) || dimensionIsTablet(context) ? 20 : 15

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      constraints: BoxConstraints(
        minWidth: MediaQuery.of(context).size.width / divisorMin, // 4.w
        maxWidth: MediaQuery.of(context).size.width / divisorMax, // 3.w
      ),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextButton(
              onPressed: onCancel,
              style: ButtonStyle(
                padding: MaterialStateProperty.all<EdgeInsets>(
                  const EdgeInsets.all(20),
                ),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.0),
                    side: const BorderSide(color: Colors.transparent),
                  ),
                ),
                foregroundColor: MaterialStateProperty.all<Color>(Colors.black),
              ),
              child: Text(
                labelCancel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    TextStyle(fontWeight: FontWeight.w700, fontSize: _fontSize),
              ),
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: TextButton(
              onPressed: loading ? null : onValidate,
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(primaryColor),
                padding: MaterialStateProperty.all<EdgeInsets>(
                  const EdgeInsets.all(20),
                ),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.0),
                    side: BorderSide(color: primaryColor),
                  ),
                ),
              ),
              child: Visibility(
                visible: !loading,
                replacement: const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(),
                ),
                child: Text(labelValidation,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: _fontSize,
                      color: Colors.white,
                    )),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

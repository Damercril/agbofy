import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';

class StringUtil {
  static bool isValidEmail(String str) {
    final emailRegExp = RegExp(
        r"^^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?)*$");
    return emailRegExp.hasMatch(str);
  }

  static String hashValue(String payload) {
    List<int> passwordEncode = utf8.encode(payload);
    Digest passwordDigest = sha512256.convert(passwordEncode);
    return passwordDigest.toString();
  }
}

extension HexColor on Color {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  /// Prefixes a hash sign if [leadingHashSign] is set to `true` (default is `true`).
  String toHex({bool leadingHashSign = true}) => '${leadingHashSign ? '#' : ''}'
      '${alpha.toRadixString(16).padLeft(2, '0')}'
      '${red.toRadixString(16).padLeft(2, '0')}'
      '${green.toRadixString(16).padLeft(2, '0')}'
      '${blue.toRadixString(16).padLeft(2, '0')}';
}

scaffoldMessenger(
  context,
  String message, {
  Color? color,
  VoidCallback? onPressedAction,
  String? labelAction,
}) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: color ?? Colors.red,
      action: SnackBarAction(
          label: labelAction ?? "Ok",
          onPressed: () {
            if (onPressedAction != null) {
              onPressedAction();
            }
          }),
    ),
  );
}

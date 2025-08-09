import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

showErrorSnackBar(BuildContext context, String message) {
  Flushbar(
    message: message,
    duration: const Duration(seconds: 4),
    backgroundColor: Colors.redAccent,
    margin: const EdgeInsets.all(8),
    borderRadius: BorderRadius.circular(8),
    flushbarPosition: FlushbarPosition.TOP,
  ).show(context);
}

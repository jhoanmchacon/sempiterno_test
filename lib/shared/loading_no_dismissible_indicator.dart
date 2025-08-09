import 'package:flutter/material.dart';

Future<T?> showNoDismissibleDialogIndicator<T>(BuildContext context) {
  return showDialog<T>(
    barrierDismissible: false,
    context: context,
    builder: (_) => const LoadingNoDismissibleIndicator(),
  );
}

class LoadingNoDismissibleIndicator extends StatelessWidget {
  const LoadingNoDismissibleIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const PopScope(
      canPop: false,
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

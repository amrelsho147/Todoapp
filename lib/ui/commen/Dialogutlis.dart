import 'package:flutter/material.dart';

void showMessageDialog(
    BuildContext context, {
      required String message,
      String? posButtenTitle,
      VoidCallback? posButtenAction,
      String? negButtenTitle,
      VoidCallback? negButtenAction,
      bool isCancelable = true,
    }) {
  List<Widget> actions = [];

  if (posButtenTitle != null) {
    actions.add(
      TextButton(
        onPressed: () {
          Navigator.pop(context);
          posButtenAction?.call();
        },
        child: Text(posButtenTitle),
      ),
    );
  }

  if (negButtenTitle != null) {
    actions.add(
      TextButton(
        onPressed: () {
          Navigator.pop(context);
          negButtenAction?.call();
        },
        child: Text(negButtenTitle),
      ),
    );
  }

  showDialog(
    context: context,
    barrierDismissible: isCancelable,
    builder: (context) {
      return AlertDialog(
        content: Text(message),
        actions: actions,
      );
    },
  );
}

void showLoadingDialog(
    BuildContext context, {
      bool isCancelable = true,
      required String message,
    }) {
  showDialog(
    context: context,
    barrierDismissible: isCancelable,
    builder: (context) {
      return AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 18),
            Expanded(child: Text(message)),
          ],
        ),
      );
    },
  );
}

void hideLoadingDialog(BuildContext context) {
  Navigator.pop(context);
}
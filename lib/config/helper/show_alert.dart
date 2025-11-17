import 'package:flutter/material.dart';

class CustomDialogs {
  void showAlert({
    required BuildContext context,
    required String title,
    required String subtitle,
    Color? color,
    List<Widget>? actions,
    bool? barrierDismissible,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible ?? true,
      builder: (context) => PopScope(
        canPop: true,
        onPopInvoked: (didPop) async => barrierDismissible ?? false,
        //onWillPop: () async => barrierDismissible ?? false,
        child: AlertDialog(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          title: Text(title),
          content: Text(subtitle),
          actions: actions ??
              [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Ok"),
                ),
              ],
        ),
      ),
    );
  }

  void showSnackbar(BuildContext context, String errorMessage) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Future.delayed(const Duration(milliseconds: 500), () {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(errorMessage)));
    });
  }

  void showConfirmationDialog({
    required BuildContext context,
    required String title,
    required String content,
    required Function onAccept,
    required Function onCancel,
  }) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                onAccept();
                Navigator.of(context).pop();
              },
              child: const Text('Aceptar'),
            ),
            TextButton(
              onPressed: () {
                onCancel();
                Navigator.of(context).pop();
              },
              child: const Text('Cancelar'),
            ),
          ],
        );
      },
    );
  }
}

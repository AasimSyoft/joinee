import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../common_libs.dart';

Future<bool?> showAlertDialog({
  required BuildContext context,
  required String title,
  required String defaultActionText,
  String? content,
  String? cancelActionText,
}) async {
  if (kIsWeb || !Platform.isIOS) {
    return showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(title),
            content: content != null ? Text(content) : null,
            actions: <Widget>[
              if (cancelActionText != null)
                TextButton(
                  child: Text(cancelActionText),
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              TextButton(
                child: Text(defaultActionText),
                onPressed: () => Navigator.of(context).pop(true),
              ),
            ],
          ),
    );
  }
  return showCupertinoDialog(
    context: context,
    builder:
        (context) => CupertinoAlertDialog(
          title: Text(title),
          content: content != null ? Text(content) : null,
          actions: <Widget>[
            if (cancelActionText != null)
              CupertinoDialogAction(
                isDefaultAction: true,
                child: Text(cancelActionText),
                onPressed: () => Navigator.of(context).pop(false),
              ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: Text(defaultActionText),
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        ),
  );
}

Future<Future<bool?>> showExceptionAlertDialog({
  required BuildContext context,
  required String title,
  required dynamic exception,
}) async => showAlertDialog(
  context: context,
  title: title,
  content: _message(exception),
  defaultActionText: 'OK',
);

String _message(dynamic exception) {
  // if (exception is AuthException) {
  //   return exception.message;
  // }
  // if (exception is ApiException) {
  //   return exception.message;
  // }
  if (exception is PlatformException) {
    return exception.message ?? exception.toString();
  }

  return exception.toString();
}

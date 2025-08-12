import 'package:flutter/services.dart';

import '../../../common_libs.dart';

class StatusBarStyleModifier extends StatelessWidget {
  const StatusBarStyleModifier({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: theme.brightness == Brightness.light
            ? Brightness.dark
            : Brightness.light,
        statusBarBrightness: theme.brightness,
      ),
      child: child,
    );
  }
}
